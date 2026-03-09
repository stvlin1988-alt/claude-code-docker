# 使用 2026 年穩定的 Node.js 20 映像檔
FROM node:20-slim

# 安裝基礎工具與 Google Cloud SDK 依賴
RUN apt-get update && apt-get install -y \
    curl \
    git \
    python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 全域安裝 Claude Code 與 Google Workspace CLI (clasp)
RUN npm install -g @anthropic-ai/claude-code @google/clasp

# 建立工作目錄
WORKDIR /app

# 安全性設定：建立非 root 用戶運行（可選，若需操作系統權限可維持 root）
# 此處維持 root 以方便操作 clasp 的設定檔掛載

# 設定環境變數預設值 (具體數值在 Zeabur Dashboard 設定)
ENV ANTHROPIC_BASE_URL=https://hnd1.aihub.zeabur.ai/v1
ENV LC_ALL=C.UTF-8
ENV LANG=C.UTF-8

# 暴露 OpenClaw 可能需要的內網通訊 Port
EXPOSE 8080

# 啟動時預設進入保持運行狀態，方便 OpenClaw 或 Console 調用
CMD ["tail", "-f", "/dev/null"]
