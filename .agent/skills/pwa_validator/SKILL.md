---
name: pwa-validator
description: Service Worker 與快取驗證器。自動比對靜態資源與 sw.js 快取清單，防止離線功能因漏檔而失效。
---

# PWA Validator (Service Worker 快取驗證器)

此技能用於保障專案 PWA 離線功能的可靠性。由於專案採用 Network-First 快取策略，任何新增或刪除的靜態資源（CSS, JS, 圖片）都必須同步更新至 `sw.js` 的 `urlsToCache` 清單。此技能透過自動化比對，防止人為疏漏。

## 執行目標

1. **資源完整性**：確保專案內所有被 `index.html` 參照的實體靜態資源，都被註冊在 `sw.js` 內。
2. **死連結偵測**：檢查 `sw.js` 中是否殘留了已經被刪除的檔案路徑。
3. **版號同步**：確保每次發布新功能時，`sw.js` 的快取版號 (`CACHE_VERSION`) 有正確對應。

## ✅ 執行步驟 (Execution Steps)

在進行版本發布準備（Release）或重大架構重構後，請執行以下步驟：

### 1. 資源提取 (Resource Extraction)
- 讀取 `index.html`，提取所有 `<link rel="stylesheet">`、`<script src="...">` 與圖片的參照路徑。
- 掃描 `modules/` 與 `styles/` 目錄下的實體檔案清單。

### 2. 快取清單比對 (Cache List Comparison)
- 讀取 `sw.js` 中的 `urlsToCache` 陣列。
- **雙向比對**：
  - 找出現有實體檔案但未加入快取的項目。
  - 找出已加入快取但實體檔案不存在的死連結。

### 3. 產出驗證報告
- 以條列方式列出【缺失的快取資源】與【殘留的無效快取】。
- 若發現缺失，主動提供修正 `sw.js` 的程式碼草稿（Diff）。

## 🛡️ 防護網建立原則 (Guardrails Setup)

- **修改限制**：此技能僅負責檢查與產生報告，**不可**直接寫入修改 `sw.js`。修改操作必須由 Agent 生成草稿後，詢問使用者是否允許覆寫。
- **繁體中文強制**：所有稽核報告與建議必須使用台灣繁體中文。
- **例外排除**：需排除動態取得或外部第三方的 API 資源（如 Google API URL），僅驗證本地靜態資源。
