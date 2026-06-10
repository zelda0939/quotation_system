---
name: browser-testing
description: 使用使用者本地 Live Server 進行瀏覽器測試的標準程序
---

# 瀏覽器測試指南

當使用者要求測試網頁、驗證功能或「打開瀏覽器」時，你**必須**遵守以下規則：

1.  **請勿使用檔案路徑**：
    *   **絕對不要**使用 `file:///` 協定直接開啟 HTML 檔案。這會導致 CORS 和模組載入錯誤。

2.  **確定連接埠 (Port)**：
    *   首先，讀取專案根目錄下的 `.vscode/settings.json` 檔案。
    *   尋找 `"liveServer.settings.port"` 設定鍵。
    *   如果找到，請使用該設定值 (例如：`5503`)。
    *   如果檔案或設定鍵不存在，預設使用連接埠 `5500`。

3.  **建構 URL**：
    *   將專案根目錄映射到 `http://localhost:<PORT>/`。
    *   範例：在連接埠 5503 測試 `index.html` -> `http://localhost:5503/index.html`。

4.  **錯誤處理**：
    *   如果連線結果為「拒絕連線 (Connection Refused)」，請提醒使用者：「請確認您已在 VS Code 中點擊 'Go Live' 啟動伺服器。」並提及預期的連接埠號。
