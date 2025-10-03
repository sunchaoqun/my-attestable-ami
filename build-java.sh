# 创建应用目录
mkdir -p apps/my-java-app

# 复制 JAR 文件
cp ~/demo/target/demo-0.0.1-SNAPSHOT.jar apps/my-java-app/

# 创建 systemd 服务文件
cat > apps/my-java-app/my-java-app.service << 'EOF'
[Unit]
Description=My Java Application
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/java -jar /apps/my-java-app/demo-0.0.1-SNAPSHOT.jar
Restart=always
User=root
WorkingDirectory=/apps/my-java-app

[Install]
WantedBy=multi-user.target
EOF

# 创建 tar 归档
tar -czf my-java-app.tar.gz apps/my-java-app/
