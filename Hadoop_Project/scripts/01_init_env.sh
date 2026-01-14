#!/bin/bash

# ============================================================
# Hadoop Cluster Initialization Script (For Huawei Cloud ECS)
# Author: Guo Jiaqi
# Description: Automate environment setup for 4-node cluster
# ============================================================

# 1. 配置 JDK 环境 (OpenJDK 8 for ARM64)
echo "[Info] Configuring JDK Environment..."
JAVA_HOME=/usr/lib/jvm/java-1.8.0-openjdk
echo "export JAVA_HOME=$JAVA_HOME" >> /etc/profile
echo "export PATH=\$PATH:\$JAVA_HOME/bin" >> /etc/profile
source /etc/profile

# 2. 修改 Host 映射
echo "[Info] Configuring Hosts..."
cat >> /etc/hosts <<EOF
192.168.0.10 master
192.168.0.11 slave1
192.168.0.12 slave2
192.168.0.13 slave3
EOF

# 3. 关闭防火墙 (CentOS/EulerOS)
systemctl stop firewalld
systemctl disable firewalld

# 4. 华为云 OBS 插件集成
# 需要从华为云官网下载 hadoop-huaweicloud-x.x.x.jar
OBS_JAR_PATH="/opt/software/hadoop-huaweicloud-2.8.3.jar"
TARGET_DIR="$HADOOP_HOME/share/hadoop/common/lib/"

if [ -f "$OBS_JAR_PATH" ]; then
    echo "[Info] Installing OBS integration plugin..."
    cp $OBS_JAR_PATH $TARGET_DIR
else
    echo "[Warning] OBS Plugin not found! Please download strictly."
fi

echo "[Success] Initialization completed. Please proceed with SSH key setup."