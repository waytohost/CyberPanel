#!/bin/bash

# Use fixed admin email
ADMIN_EMAIL="root@localhost"

# Define the base directory for vhost.conf files
VHOST_DIR="/usr/local/lsws/conf/vhosts"

# Generate domain-user mapping file from /etc/passwd
MAPPING_FILE="/usr/src/domain_user_list.txt"
awk -F: '$6 ~ /^\/home\/.*\..*/ { split($6, a, "/"); print $1 ":" a[3] }' /etc/passwd > "$MAPPING_FILE"

# Declare associative array to hold domain-user mappings
declare -A DOMAIN_USER_MAP

# Load the mapping file into the associative array
while IFS=":" read -r user domain; do
  DOMAIN_USER_MAP["$domain"]="$user"
done < "$MAPPING_FILE"

# Loop through all vhost directories
for vhost_dir in "$VHOST_DIR"/*/; do
  DOMAIN=$(basename "$vhost_dir")
  VHOST_CONF="$vhost_dir/vhost.conf"

  USER="${DOMAIN_USER_MAP[$DOMAIN]}"

  if [ -z "$USER" ]; then
    echo "No user found for domain $DOMAIN. Skipping."
    continue
  fi

  CONTENT="
docRoot                   \$VH_ROOT/public_html
vhDomain                  \$VH_NAME
vhAliases                 www.\$VH_NAME
adminEmails               $ADMIN_EMAIL
enableGzip                1
enableIpGeo               1

index  {
  useServer               0
  indexFiles              index.php, index.html
}

errorlog \$VH_ROOT/logs/\$VH_NAME.error_log {
  useServer               0
  logLevel                WARN
  rollingSize             10M
}

scripthandler  {
  add                     lsapi:$USER php
}

extprocessor $USER {
  type                    lsapi
  address                 UDS://tmp/lshttpd/$USER.sock
  maxConns                10
  env                     LSAPI_CHILDREN=10
  initTimeout             600
  retryTimeout            0
  persistConn             1
  pcKeepAliveTimeout      1
  respBuffer              0
  autoStart               1
  path                    /usr/local/lsws/lsphp74/bin/lsphp
  extUser                 $USER
  extGroup                $USER
  memSoftLimit            2047M
  memHardLimit            2047M
  procSoftLimit           400
  procHardLimit           500
}

accesslog \$VH_ROOT/logs/\$VH_NAME.access_log {
  useServer               0
  logFormat               \"%h %l %u %t \\\"%r\\\" %>s %b \\\"%{Referer}i\\\" \\\"%{User-Agent}i\"
  logHeaders              5
  rollingSize             10M
  keepDays                10
  compressArchive         1
}

vhssl  {
  keyFile                 /etc/letsencrypt/live/$DOMAIN/privkey.pem
  certFile                /etc/letsencrypt/live/$DOMAIN/fullchain.pem
  certChain               1
  sslProtocol             24
  enableECDHE             1
  renegProtection         1
  sslSessionCache         1
  enableSpdy              15
  enableStapling          1
  ocspRespMaxAge          86400
}
"

  if [ -f "$VHOST_CONF" ]; then
    cp "$VHOST_CONF" "${VHOST_CONF}.bak"
    echo "$CONTENT" > "$VHOST_CONF"
    echo "$(date): Updated $VHOST_CONF with user $USER" >> /var/log/vhost_update.log
    echo "✅ Updated $VHOST_CONF for domain $DOMAIN (user: $USER)"
  else
    echo "⚠️  No vhost.conf found in $vhost_dir"
  fi
done

