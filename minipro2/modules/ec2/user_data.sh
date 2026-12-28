#!/bin/bash
set -euo pipefail
trap 'echo "User Data 실패: $LINENO 번째 줄" >&2' ERR

# 웹 서버와 MySQL 드라이버 설치
dnf install -y httpd php8.4 php8.4-fpm php8.4-mysqlnd awscli-2

# IMDSv2에서 EC2 사설 IP 조회
metadata=http://169.254.169.254/latest
token=$(curl -fsS --max-time 5 --retry 3 -X PUT "$metadata/api/token" \
  -H 'X-aws-ec2-metadata-token-ttl-seconds: 60')
private_ip=$(curl -fsS --max-time 5 --retry 3 "$metadata/meta-data/local-ipv4" \
  -H "X-aws-ec2-metadata-token: $token")
unset token
echo "$private_ip" > /var/www/private-ip.txt

# DB 접속 주소와 Secret ARN 저장
cat > /var/www/db-config.json <<'JSON'
${db_config}
JSON

# PHP 페이지 생성
cat > /var/www/html/index.php <<'PHP'
<?php ini_set('display_errors', '0'); ?>
<!doctype html>
<html lang="ko">
<head>
  <meta charset="utf-8">
  <title>Mini Project 2</title>
</head>
<body>
  <h1>Mini Project 2</h1>
  <p>EC2 호스트명: <?= htmlspecialchars(gethostname() ?: '확인 불가') ?></p>
  <p>Private IP: <?= htmlspecialchars(trim(file_get_contents('/var/www/private-ip.txt')) ?: '확인 불가') ?></p>
  <p>PHP: <?= '실행 중 (' . PHP_VERSION . ')' ?></p>
  <p>MySQL 드라이버: <?= extension_loaded('mysqli') ? 'mysqli 로드됨' : '미로드' ?></p>
  <form method="post">
    <button type="submit">DB 연결 및 SELECT 1 확인</button>
  </form>
  <?php
  if ($_SERVER['REQUEST_METHOD'] === 'POST') {
      try {
          // IAM 역할로 현재 DB 인증정보 읽기
          $config = json_decode(file_get_contents('/var/www/db-config.json'), true, 512, JSON_THROW_ON_ERROR);
          $command = [
              '/usr/bin/aws', 'secretsmanager', 'get-secret-value',
              '--region', $config['region'], '--secret-id', $config['secret_arn'],
              '--query', 'SecretString', '--output', 'text', '--no-cli-pager',
              '--cli-connect-timeout', '5', '--cli-read-timeout', '5',
          ];
          $process = proc_open($command, [
              0 => ['file', '/dev/null', 'r'],
              1 => ['pipe', 'w'],
              2 => ['file', '/dev/null', 'w'],
          ], $pipes);
          if (!is_resource($process)) {
              throw new RuntimeException('Secret 조회 실패');
          }
          $secretJson = stream_get_contents($pipes[1]);
          fclose($pipes[1]);
          if (proc_close($process) !== 0 || $secretJson === false) {
              throw new RuntimeException('Secret 조회 실패');
          }
          $secret = json_decode($secretJson, true, 512, JSON_THROW_ON_ERROR);
          unset($secretJson);

          // TLS로 연결하고 SELECT 1 확인
          mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
          $db = mysqli_init();
          $db->options(MYSQLI_OPT_CONNECT_TIMEOUT, 5);
          $db->options(MYSQLI_OPT_SSL_VERIFY_SERVER_CERT, true);
          $db->ssl_set(null, null, '/var/www/rds-ca.pem', null, null);
          $db->real_connect($config['endpoint'], $secret['username'], $secret['password'], null, 3306, null, MYSQLI_CLIENT_SSL);
          unset($secret);
          $result = $db->query('SELECT 1')->fetch_row();
          $db->close();

          if ((string) ($result[0] ?? '') !== '1') {
              throw new RuntimeException('SELECT 1 결과 불일치');
          }
          echo '<p>DB 연결 성공 · SELECT 1 결과: ' . (int) $result[0] . '</p>';
      } catch (Throwable $error) {
          error_log('Aurora 연결 또는 SELECT 1 검사 실패');
          echo '<p>DB 연결 또는 SELECT 1 검사 실패</p>';
      }
  }
  ?>
</body>
</html>
PHP
echo 'DirectoryIndex index.php' > /etc/httpd/conf.d/web-index.conf

# ALB 상태 검사 페이지 생성
echo 'OK' > /var/www/html/health.html

# 웹 서비스 시작
systemctl enable --now php-fpm
systemctl enable --now httpd

# 최초 부팅 시 응답 확인
curl -fsS http://127.0.0.1/health.html | grep -qx 'OK'
page=$(curl -fsS http://127.0.0.1/index.php)
grep -Fq "Private IP: $private_ip" <<< "$page"
grep -Fq 'PHP: 실행 중 (' <<< "$page"
grep -Fq 'MySQL 드라이버: mysqli 로드됨' <<< "$page"

# Aurora TLS 접속용 CA 인증서 준비
curl -fsS --max-time 15 --retry 3 \
  'https://truststore.pki.rds.amazonaws.com/${db_region}/${db_region}-bundle.pem' \
  -o /var/www/rds-ca.pem.tmp
mv /var/www/rds-ca.pem.tmp /var/www/rds-ca.pem
