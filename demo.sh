#!/bin/bash
# Cloud Lab demo: shows everything from the terminal. Run with: bash demo.sh

line() { echo; echo "=================================================="; echo "$1"; echo "=================================================="; }

# ---- 1. Where is the server? ----
line "1. WHERE IS THE SERVER? (AWS EC2)"
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
meta() { curl -s -H "X-aws-ec2-metadata-token: $TOKEN" "http://169.254.169.254/latest/meta-data/$1"; }
echo "Provider       : Amazon Web Services (EC2)"
echo "Instance ID    : $(meta instance-id)"
echo "Instance type  : $(meta instance-type)"
echo "Zone           : $(meta placement/availability-zone)  (Mumbai)"
echo "Public IP      : $(meta public-ipv4)"
echo "Private IP     : $(meta local-ipv4)"
echo "Hostname       : $(hostname)"
echo "Operating sys  : $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"

# ---- 2. Services ----
line "2. SERVICES RUNNING"
for s in httpd mariadb php-fpm; do
  printf "%-10s : %s\n" "$s" "$(systemctl is-active $s)"
done
echo "PHP version    : $(php -v | head -1)"
echo "Apache version : $(httpd -v | head -1)"

# ---- 3. Website files ----
line "3. WEBSITE FILES (/var/www/html)"
ls /var/www/html

# ---- 4. Open every page from the terminal ----
line "4. OPENING PAGES FROM THE TERMINAL"
for p in projects.html index.html xml_view.php student_form.html display.php; do
  code=$(curl -s -o /tmp/page.out -w "%{http_code}" "http://localhost/$p")
  title=$(grep -io '<title>[^<]*' /tmp/page.out | head -1 | sed 's/<title>//I')
  printf "%-20s HTTP %s   Title: %s\n" "$p" "$code" "$title"
done

line "HUB PAGE HTML (curl http://localhost/projects.html)"
curl -s http://localhost/projects.html | head -40
echo "... (first 40 lines shown)"

# ---- 5. Database ----
line "5. DATABASE (MariaDB, MySQL compatible)"
sudo mysql -e "SHOW DATABASES LIKE 'lab_db';"
sudo mysql -e "USE lab_db; SHOW TABLES;"
echo
echo "--- student_master ---"
sudo mysql -e "USE lab_db; SELECT * FROM student_master;"
echo
echo "--- student_marks ---"
sudo mysql -e "USE lab_db; SELECT * FROM student_marks;"

line "DEMO COMPLETE"
