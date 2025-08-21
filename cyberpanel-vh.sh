#!/bin/bash

# Define file paths
domain_file="domain.txt"
config_file="/usr/local/lsws/conf/httpd_config.conf"
backup_file="/usr/local/lsws/conf/httpd_config.conf_or"
edit_file="/usr/local/lsws/conf/httpd_config.conf_edit"

# Step 1: Copy all domains from CyberPanel to domain.txt
echo "Collecting all domains from CyberPanel..."
ls /home/ | grep -E '^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$' > "$domain_file"
echo "Domains saved to $domain_file."

# Step 2: Create backups of the configuration file
if [ -f "$config_file" ]; then
    echo "Creating backups of the configuration file..."
    cp "$config_file" "$backup_file"
    cp "$config_file" "$edit_file"
    echo "Backup created: $backup_file"
    echo "Editable file created: $edit_file"
else
    echo "Error: Configuration file $config_file not found!"
    exit 1
fi

# Step 3: Check and add the header line if it doesn't exist
header="############## VirtualHost configurations ################"
if ! grep -qF "$header" "$edit_file"; then
    echo "Adding header line to the configuration file."
    echo "" >> "$edit_file"
    echo "$header" >> "$edit_file"
    echo "" >> "$edit_file"
else
    echo "Header line already exists in the configuration file."
fi

# Step 4: Append VirtualHost configurations to the edit file
echo "Editing the configuration file: $edit_file"
while IFS= read -r domain; do
    [ -z "$domain" ] && continue  # Skip empty lines
    echo "Adding configuration for domain: $domain"
    echo "virtualHost $domain {" >> "$edit_file"
    echo "  vhRoot                  /home/$domain" >> "$edit_file"
    echo "  configFile              \$SERVER_ROOT/conf/vhosts/$domain/vhost.conf" >> "$edit_file"
    echo "  allowSymbolLink         1" >> "$edit_file"
    echo "  enableScript            1" >> "$edit_file"
    echo "  restrained              1" >> "$edit_file"
    echo "}" >> "$edit_file"
    echo "" >> "$edit_file"
done < "$domain_file"

echo "Configuration edits complete. Updated file: $edit_file"


echo "All tasks completed successfully."
