#!/bin/bash

# Script to generate a new OpenLiteSpeed configuration with domain mappings and VirtualHost entries
# Author: Nevin Davis
# Date: $(date +"%Y-%m-%d")

# Define file paths
DOMAIN_FILE="/usr/local/lsws/conf/vhosts/domain.txt"
CONFIG_FILE="/usr/local/lsws/conf/httpd_config.conf"
NEW_CONFIG_FILE="/usr/local/lsws/conf/httpd_config_new.conf"
DEFAULT_CONFIG_FILE="/usr/local/lsws/conf/default_httpd_config_.conf"
CYBERPANEL_VHOSTS_DIR="/usr/local/lsws/conf/vhosts"

# Step 1: Download Default HTTPD Configuration
echo "========================================="
echo "Downloading Default HTTPD Configuration"
echo "========================================="
if wget -O "$DEFAULT_CONFIG_FILE" "http://panelwebhosting.org/script/cyberpanel/default_httpd_config_.conf"; then
    echo "Default HTTPD configuration downloaded successfully: $DEFAULT_CONFIG_FILE"
else
    echo "Error: Failed to download default HTTPD configuration!"
    exit 1
fi

# Set file Ownership and Permission
chown lsadm:nogroup "$DEFAULT_CONFIG_FILE"
chmod 750 "$DEFAULT_CONFIG_FILE"


# Step 2: Collect Domains from CyberPanel
echo "========================================="
echo "Listing Domains and Subdomains on CyberPanel Server"
echo "========================================="
if [ ! -d "$CYBERPANEL_VHOSTS_DIR" ]; then
    echo "Error: LiteSpeed vhosts directory not found at $CYBERPANEL_VHOSTS_DIR"
    exit 1
fi

# Clear domain file
> "$DOMAIN_FILE"

# List domains and subdomains
echo "Domains and Subdomains from LiteSpeed vhosts:"
ls -d "$CYBERPANEL_VHOSTS_DIR"/*/ 2>/dev/null | awk -F'/' '{print $(NF-1)}' | grep -v -i '^Example$' | while read -r domain; do
    echo "- $domain"
    echo "$domain" >> "$DOMAIN_FILE"
done

echo "Saved domain list to: $DOMAIN_FILE"

# Set ownership for domain.txt
chown lsadm:nogroup "$DOMAIN_FILE"

# Step 3: Start Building New Configuration File
echo "========================================="
echo "Creating New Configuration File"
echo "========================================="
{
    echo "# This is a new configuration file with VirtualHost entries"
    echo ""
    echo "############## Default HTTPD Configuration Include ################"
    echo "include $DEFAULT_CONFIG_FILE"
    echo ""
    echo "############## Configurations ################"
} > "$NEW_CONFIG_FILE"

# Step 4: Append Listener Mappings for HTTP, HTTPS, and IPv6
echo "Appending Listener mappings for HTTP, HTTPS, and IPv6 to $NEW_CONFIG_FILE"
listener_block_added=false

while IFS= read -r domain; do
    [ -z "$domain" ] && continue  # Skip empty lines

    echo "Adding configurations for domain: $domain"

    if [ "$listener_block_added" = false ]; then
        # HTTP Listener
        cat <<EOL >> "$NEW_CONFIG_FILE"

############## Mapping for port 80 (HTTP) ################
listener Default {
  map                     $domain $domain
  address                 *:80
  secure                  0
}
EOL

        # HTTPS Listener
        cat <<EOL >> "$NEW_CONFIG_FILE"

############## Mapping for port 443 (HTTPS) ################
listener SSL {
  map                     $domain $domain
  address                 *:443
  secure                  1
  keyFile                 /etc/letsencrypt/live/$domain/privkey.pem
  certFile                /etc/letsencrypt/live/$domain/fullchain.pem
  certChain               1
  sslProtocol             24
  enableECDHE             1
  renegProtection         1
  sslSessionCache         1
  enableSpdy              15
  enableStapling          1
  ocspRespMaxAge          86400
}
EOL

        # IPv6 Listener
        cat <<EOL >> "$NEW_CONFIG_FILE"

############## Mapping for port 443 (IPv6 HTTPS) ################
listener SSL IPv6 {
  map                     $domain $domain
  address                 [ANY]:443
  secure                  1
  keyFile                 /etc/letsencrypt/live/$domain/privkey.pem
  certFile                /etc/letsencrypt/live/$domain/fullchain.pem
  certChain               1
  sslProtocol             24
  enableECDHE             1
  renegProtection         1
  sslSessionCache         1
  enableSpdy              15
  enableStapling          1
  ocspRespMaxAge          86400
}
EOL

        listener_block_added=true
    else
        # Map additional domains to existing listeners
        sed -i "/listener Default {/a \ \ map                     $domain $domain" "$NEW_CONFIG_FILE"
        sed -i "/listener SSL {/a \ \ map                     $domain $domain" "$NEW_CONFIG_FILE"
        sed -i "/listener SSL IPv6 {/a \ \ map                     $domain $domain" "$NEW_CONFIG_FILE"
    fi
done < "$DOMAIN_FILE"

# Step 5: Add VirtualHost Entries
echo "========================================="
echo "Adding VirtualHost Configurations"
echo "========================================="
{
    echo ""
    echo "############## VirtualHost entry ################"
} >> "$NEW_CONFIG_FILE"

while IFS= read -r domain; do
    [ -z "$domain" ] && continue

    cat <<EOL >> "$NEW_CONFIG_FILE"
virtualHost $domain {
  vhRoot                  /home/$domain
  configFile              \$SERVER_ROOT/conf/vhosts/$domain/vhost.conf
  allowSymbolLink         1
  enableScript            1
  restrained              1
}
EOL
done < "$DOMAIN_FILE"

# Step 6: Set Ownership and Restart OpenLiteSpeed
chown lsadm:nogroup "$NEW_CONFIG_FILE"

echo "Reloading OpenLiteSpeed to apply changes..."
/usr/local/lsws/bin/lswsctrl restart

if [ $? -eq 0 ]; then
    echo "OpenLiteSpeed restarted successfully."
else
    echo "Error: Failed to restart OpenLiteSpeed. Please check the configuration file."
    exit 1
fi


## Set file ownership and permission for NEW CONFIG FILE ##
chown lsadm:nogroup "$NEW_CONFIG_FILE"
chmod 750 "$NEW_CONFIG_FILE"

echo "New configuration file created successfully: $NEW_CONFIG_FILE"
echo "All tasks completed successfully."
