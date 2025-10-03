# Enable the set-hostname-imds service. This will set the hostname
# based on IMDS in place of cloud-init

echo "enable set-hostname-imds.service" >> /usr/lib/systemd/system-preset/80-amzn-overrides.preset

# Enable SSH service
echo "enable sshd.service" >> /usr/lib/systemd/system-preset/80-amzn-overrides.preset

# Enable SSM Agent service
echo "enable amazon-ssm-agent.service" >> /usr/lib/systemd/system-preset/80-amzn-overrides.preset

if [ -f "/apps/my-java-app/my-java-app.service" ]; then
    cp /apps/my-java-app/my-java-app.service /etc/systemd/system/
    chmod 644 /etc/systemd/system/my-java-app.service
    echo "enable my-java-app.service" >> /usr/lib/systemd/system-preset/80-amzn-overrides.preset
fi

systemctl preset set-hostname-imds

systemctl preset sshd
systemctl preset amazon-ssm-agent

systemctl preset my-java-app