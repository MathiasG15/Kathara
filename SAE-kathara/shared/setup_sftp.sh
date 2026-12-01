apt-get update -y
apt-get install -y openssh-server

useradd -m sftp_user
echo "sftp_user:1234" | chpasswd

mkdir -p /home/sftp_user/uploads
chown sftp_user:sftp_user /home/sftp_user/uploads

echo "
Match User sftp_user
    ForceCommand internal-sftp
    PasswordAuthentication yes
" >> /etc/ssh/sshd_config

service ssh start
