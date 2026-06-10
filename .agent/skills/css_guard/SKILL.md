---
name: css-guard
description: CSS 樣式隔離與污染檢查器。自動掃描 CSS 檔案，防止全域選擇器污染元件庫，並確保 CSS 變數的正當使用。
---

# CSS Guard (CSS 樣式隔離守衛)

此技能用於扮演「前端樣式稽核員」的角色。專案經歷了 CSS 模組化拆分，為了防止樣式牽一髮動全身（例如曾發生 `button:hover` 染綠其他元件的問題），Agent 必須在修改或新增 CSS 時，呼叫此技能進行嚴格的封裝性檢查。

## 執行目標

1. **防止全域污染**：偵測並警告過於泛用的 HTML 標籤選擇器（如 `button`, `div`, `input` 等直接下樣式）。
2. **變數正確性**：檢查新增的 CSS Variables 是否有妥善定義在 `variables.css` 中，防止未定義變數。
3. **強制模組化**：確保所有的樣式都有其對應的語意化 class namespace。

## ✅ 執行步驟 (Execution Steps)

當需要修改樣式或執行 `css-guard` 檢查時，請遵循以下步驟：

### 1. 樣式解析與掃描
- 讀取目標被修改的 CSS 檔案。
- 掃描所有新增或修改的選擇器（Selectors）。

### 2. 隔離性檢查 (Isolation Check)
- **拒絕使用**裸標籤選擇器（如 `button { ... }`），必須要求改用 `.btn-xxx` 或加上範圍限定（如 `.modal-container button`）。
- **特例允許**：只有 `base.css` 或 `reset.css` 允許直接對原生標籤進行重置。

### 3. 變數驗證 (Variable Validation)
- 提取所有的 `var(--xxx)`。
- 比對專案內的 `variables.css`，確保變數確實存在。

### 4. 產出稽核報告
- 若有違規，必須以 GitHub Alert (`> [!WARNING]`) 標示出違規行數與建議修改的 Class 結構。
- 若全數通過，回報「CSS 隔離性檢查通過 🛡️」。

## 🛡️ 防護網建立原則 (Guardrails Setup)

- **草稿確認 (Draft Confirmation)**：在主動幫使用者修改/修復 CSS 之前，必須先產出修改草稿，徵求使用者確認後才能寫入，防範破版。
- **繁體中文強制**：所有警告訊息與報告必須使用台灣繁體中文。
