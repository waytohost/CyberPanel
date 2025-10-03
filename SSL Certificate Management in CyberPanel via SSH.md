# SSL Certificate Management in CyberPanel via SSH

## 🔒 SSL Certificate Management In CyberPanel

We can issue an SSL certificate either via **SSH** or through the **CyberPanel dashboard**. In this guide, we will focus on installing SSL using **SSH**, which gives you more control, especially for bulk domain management or troubleshooting failed SSL requests.

---

## ⚙️ Set Default CA for acme.sh

Before issuing any SSL certificates, make sure `acme.sh` uses **Let's Encrypt** as the default Certificate Authority:

```bash
/root/.acme.sh/acme.sh --set-default-ca --server letsencrypt
```

**🔹 Flags Explanation:**
- `--set-default-ca` → Sets the default Certificate Authority
- `--server letsencrypt` → Specifies Let's Encrypt as the CA

---

## 🖥️ Issue SSL for a Single Domain

You can issue SSL for a single domain via SSH:

```bash
cyberpanel issueSSL --domainName domain.com
```

**Replace `domain.com` with your actual domain.**

**Note:** If the process fails, you may need to remove previous SSL files.

---

## 🧹 Remove Existing SSL Files

If issuing SSL fails, remove old SSL data:

```bash
rm -rf /etc/letsencrypt/live/domain.com
rm -rf /etc/letsencrypt/archive/domain.com
rm -rf /etc/letsencrypt/renewal/domain.com.conf
```

Then retry:

```bash
cyberpanel issueSSL --domainName domain.com
```

---

## 📋 Issue SSL for Multiple Domains

### Step 1: Create a domains list file
```bash
vi /usr/src/domains.txt
```

### Step 2: Add one domain per line:
```
domain1.com
domain2.com
domain3.com
www.domain1.com
www.domain2.com
```

### Step 3: Run SSL issuance loop
```bash
for i in $(cat /usr/src/domains.txt); do
    cyberpanel issueSSL --domainName $i
done
```

---

## 🌐 Issue SSL for All Domains on Server

### Automatically generate domain list:
```bash
ls -1 /usr/local/lsws/conf/vhosts | sort -u > /usr/src/domains.txt
```

**Command Explanation:**
- `ls -1` → lists directories one per line
- `sort -u` → removes duplicates
- Output saved to `/usr/src/domains.txt`

### Issue SSL for all domains:
```bash
for i in $(cat /usr/src/domains.txt); do
    cyberpanel issueSSL --domainName $i
done
```

---

## 🛠️ Troubleshooting SSL Issues

### Check Let's Encrypt Logs:
```bash
tail -f /var/log/letsencrypt/letsencrypt.log
```

### Check CyberPanel SSL Logs:
```bash
tail -f /usr/local/CyberCP/logs/lscp.log
```

### Force SSL Renewal:
```bash
# Force renew a specific domain
/root/.acme.sh/acme.sh --renew -d domain.com --force
```

### Check Domain DNS Resolution:
```bash
# Ensure domain resolves to your server
nslookup domain.com
dig domain.com
```

---

## ⚡ Quick One-Liners

### Issue SSL for All Domains (One-liner):
```bash
ls -1 /usr/local/lsws/conf/vhosts | sort -u | while read domain; do cyberpanel issueSSL --domainName "$domain"; done
```

### Renew All SSL Certificates:
```bash
/root/.acme.sh/acme.sh --renew-all
```

---

## 💡 Tips & Notes

### ✅ Best Practices:
- 🔹 Always backup SSL files before removing them
- 🔹 Ensure ports **80** & **443** are open for Let's Encrypt validation
- 🔹 Works for both single and bulk domain issuance
- 🔹 Check logs at `/usr/local/CyberCP/logs/` if CyberPanel fails
- 🔹 Use `domains.txt` for easier mass SSL deployment
- 🔹 Monitor SSL expiration dates regularly
- 🔹 Set up automatic renewal for SSL certificates

### 🛡️ Security Considerations:
- Keep private keys secure (`/etc/letsencrypt/archive/`)
- Regularly update SSL certificates
- Monitor for certificate revocation
- Use strong encryption algorithms

### 🔄 Automation:
Set up cron job for SSL renewal:
```bash
# Add to crontab (crontab -e)
# Renew SSL certificates monthly
0 2 1 * * /root/.acme.sh/acme.sh --renew-all
```

This comprehensive SSL management guide ensures your CyberPanel domains maintain valid and secure SSL certificates! 🔒🚀
