---
name: git-diff-zip
description: 匯出兩個 Git Commit 之間的差異檔案並壓縮成 ZIP
---

# Git Diff Zip Skill

此技能協助 Agent 自動匯出兩個 Git Commit 之間的差異檔案，並保持原始目錄結構打包成 ZIP 檔，非常適合用於差異部署或變更備份。

## 🎯 執行目標

1. **精確提取**：比較兩個 Commit 的差異，並排除已刪除的檔案。
2. **完整打包**：執行腳本將差異檔案連同目錄結構打包為 ZIP。
3. **確實驗證**：確保生成的 ZIP 檔案存在並正確回報給使用者。

## 🛡️ 防護網與邊界條件 (Guardrails)

1. **Commit 驗證**：若 PowerShell 腳本拋出錯誤（例如 Commit Hash 無效或不存在），**必須立刻停止執行並向使用者回報**，絕不允許假裝任務成功。
2. **產出驗證**：腳本執行完畢後，必須檢查輸出的 ZIP 檔是否存在，若檔案未成功生成需主動提出警告。
3. **繁體中文強制**：所有的過程回報、錯誤訊息與對話，皆必須使用台灣繁體中文。

## 📥 參數

- `Commit1` (Required): 舊的 Commit Hash (Base)，也支援如 `HEAD~1` 的相對指標。
- `Commit2` (Required): 新的 Commit Hash (Target)，也支援如 `HEAD`。
- `OutputDir` (Optional): ZIP 檔輸出的目標目錄。未填寫則預設為當前專案目錄。

## ✅ 執行步驟 (Checklist)

### 步驟 1：執行打包腳本
請在專案根目錄下，使用 `run_command` 工具執行以下 PowerShell 指令。
*(注意：若有指定 OutputDir，請一併帶上參數)*

```powershell
./.agent/skills/git_diff_zip/scripts/diff_export.ps1 -Commit1 <Commit1> -Commit2 <Commit2>
```

### 步驟 2：攔截與處理錯誤
- **若指令執行失敗（Exit Code 非 0）**：表示可能有未預期的錯誤或無效的 Commit Hash。請停止並詳細將錯誤原因回報給使用者。
- **若指令執行成功**：進入步驟 3。

### 步驟 3：驗證產出結果
- 腳本預設會產出名為 `diff_<Commit1>_<Commit2>.zip` 的檔案（若 Commit 過長可能會被截斷）。
- **驗證**：請嘗試確認該 ZIP 檔案是否確實存在於您的工作區目錄中。

### 步驟 4：完成回報
向使用者報告任務已完成，並明確提供產出的 ZIP **檔案名稱與所在路徑**，以便使用者取用。
