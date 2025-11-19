#!/bin/sh

# 定义压缩包名称
ZIP_FILE="download.a1gamecdn.com.zip"
BASE_URL="https://r2-gateway.k8admin.vip"
DOWNLOAD_BASE_URL="https://deploy.k8admin.vip/deploy/web/"
USER_NAME="web"
PASSWORD="web12EE44B"
PROJECT_NAME="a1game"


# 压缩 dist 目录
echo "正在压缩文件..."
# 删除旧的压缩包
[ -f "$ZIP_FILE" ] && rm "$ZIP_FILE"
# 压缩 dist 目录到指定 ZIP 文件
cd dist && zip -r "../$ZIP_FILE" ./* > /dev/null && cd ..
echo "🎉 压缩完成：$ZIP_FILE"

#
echo "请选择发布环境:"
select opt in "dev" "pre" "pro"; do
  case $opt in
    "dev")
      echo "发布中，请稍后..."
      deploy upload -baseUrl $BASE_URL -downloadBaseUrl $DOWNLOAD_BASE_URL -username $USER_NAME -password $PASSWORD -project $PROJECT_NAME -env dev -filePath $ZIP_FILE -proxyType socks5 -proxy 192.168.3.241:10808
      echo "Dev 发布成功"
      break
      ;;
    "pre")
      echo "发布中，请稍后..."
      # 先在远程创建目录
      deploy upload -baseUrl $BASE_URL -downloadBaseUrl $DOWNLOAD_BASE_URL -username $USER_NAME -password $PASSWORD -project $PROJECT_NAME -env pre -filePath $ZIP_FILE -proxyType socks5 -proxy 192.168.3.241:10808
      echo "Pre 发布成功"
      break
      ;;
    "pro")
      echo "发布中，请稍后..."
      deploy upload -baseUrl $BASE_URL -downloadBaseUrl $DOWNLOAD_BASE_URL -username $USER_NAME -password $PASSWORD -project $PROJECT_NAME -env pro -filePath $ZIP_FILE -proxyType socks5 -proxy 192.168.3.241:10808
      echo "Pro 发布成功"
      break
      ;;
    *) echo "无效的选项";;
  esac
done

## 清理本地压缩文件
rm $ZIP_FILE