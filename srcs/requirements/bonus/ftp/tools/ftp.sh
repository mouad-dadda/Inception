#!/bin/sh
set -e

mkdir -p /var/run/vsftpd/empty

cat << EOF > /etc/vsftpd.conf
listen=YES
anonymous_enable=NO
local_enable=YES
write_enable=YES
chroot_local_user=YES
allow_writeable_chroot=YES
local_root=/var/www/html
pasv_enable=YES
pasv_min_port=40000
pasv_max_port=40005
pasv_address=127.0.0.1

EOF

if [ ! -d "/home/${FTP_USER}" ]; then
  echo "FTP: Creating user ${FTP_USER}..."
  useradd -m -s /bin/bash "${FTP_USER}"
  echo "${FTP_USER}:${FTP_PASSWORD}" | chpasswd

  usermod -aG www-data "${FTP_USER}"
fi

echo "FTP: Starting vsftpd daemon."

exec vsftpd /etc/vsftpd.conf
