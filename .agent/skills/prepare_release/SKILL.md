---
name: prepare-release
description: 準備發布新版本，自動更新版號、Changelog 與相關設定檔
---

# Prepare Release Skill

此技能用於協助開發者準備專案的新版本發布。包含自動判斷版號、更新版本檔案、維護 Changelog，以及同步更新必要的專案設定檔（如 Service Worker）。

## 🎯 執行目標

1. **環境安全**：確保 Git 工作區乾淨，避免發布未預期的變更。
2. **智慧版號**：透過 Git 歷史紀錄準確推算 Major/Minor/Patch 升級。
3. **安全更新**：在修改任何檔案前，必須先產出版號與 Changelog 草稿讓使用者確認。
4. **完整同步**：除了版號，還要確保 `CHANGELOG.md`、`README.md` 與 `sw.js` (若有) 都能對齊新版號。

## 🛡️ 防護網與邊界條件 (Guardrails)

1. **Git 狀態防護**：若 `git status` 顯示有未提交 (uncommitted) 的變更，必須停止流程並詢問使用者是否要先 commit，**絕對不可在不乾淨的狀態下強行覆蓋版號檔案**。
2. **寫入前確認**：**絕對不可擅自修改檔案**。必須先輸出草稿，使用者回覆「確認/OK」後，才可使用修改檔案的工具 (`replace_file_content` 等)。
3. **繁體中文強制**：生成的 Changelog 與 README 更新，皆必須使用台灣繁體中文（如：修復 Bug、實作、優化），不可使用大陸用語。

## ✅ 執行步驟 (Checklist)

### 步驟 1：環境檢查與分析
1. 使用指令檢查 Git 狀態：`git status -s`。若有未提交檔案，請先暫停並提醒使用者。
2. 確認當前版本：讀取專案中的版本定義檔案（優先順序：`version.js` > `package.json` > `manifest.json`），取得當前版號（例如 `v1.7.36`）。

### 步驟 2：決定新版號與生成草稿 (Drafting)
1. 使用 `git log` 分析自上次發布以來的變更，自動建議合適的版本號升級類型：
   - **Major**: 累積大量新功能或架構重構 (例如超過 10 個 feature commits，或有明顯的 BREAKING CHANGE)。
   - **Minor**: 一般功能新增 (例如小於 10 個 feature commits)。
   - **Patch**: 僅有 Bug 修復或小優化。
2. 草擬 Changelog 內容（需基於 git diff 或近期 commit 總結，並分為 `### 新增`、`### 修復`、`### 優化` 等區塊）。
3. **向使用者提案**：在對話框中輸出以下內容，並暫停等待回覆：
   - 預計升級版號（例如 `v1.8.0`）。
   - Changelog 更新草稿。
   - 預計將會修改的檔案清單 (例如 `version.js`, `CHANGELOG.md`, `sw.js`)。

### 步驟 3：確認後寫入檔案 (Save to Files)
獲得使用者明確同意後，依序安全地更新以下檔案：

1. **更新 `version.js` / `package.json`**:
   - 將舊版號安全替換為新版號。若有 `releaseDate` 也請更新為當前日期（YYYY-MM-DD）。
2. **更新 `sw.js` (快取破壞)**:
   - 若專案中有 `sw.js` 且包含快取版本號（如 `CACHE_NAME = 'app-cache-vX.X.X'`），請同步更新為新版號。
3. **更新 `CHANGELOG.md`**:
   - 在檔案頂端插入草稿中確認過的新版本區塊，並帶上當前日期（例如 `## [v1.8.0] - 2026-05-29`）。
4. **更新 `README.md`**:
   - 依照專案的 `write-readme` 技能規範執行。
   - 僅對**與此版本相關的功能變更**進行增量更新（例如新增的功能特點或 API 說明）。不要覆蓋既有的重要資訊。

### 步驟 4：完成回報
告知使用者所有檔案皆已更新完畢，並建議使用者可以進行 `git commit` 與發布動作。
