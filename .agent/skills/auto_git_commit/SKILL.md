---
name: auto-git-commit
description: 智慧 Git 提交助理。自動分析差異產生符合規範的繁體中文 Commit Message，並在取得授權後執行本地提交，嚴禁自動推送。
---

# Auto Git Commit (智慧 Git 提交助理)

此技能用於協助開發者快速且規範地建立 Git Commit。Agent 將扮演「版本控制專家」的角色，深入分析程式碼差異，並撰寫結構清晰、語意精準且符合專案規範的提交訊息。

## 執行目標

1. **精準總結**：精確提煉出修改了哪些功能、修復了什麼問題或重構了什麼架構。
2. **遵守規範**：強制使用 Conventional Commits 格式（如 `feat:`, `fix:`, `refactor:`, `style:` 等），並且內容必須是**台灣繁體中文**。
3. **安全提交**：嚴格控管提交流程，禁止任何未經授權的操作。

## ✅ 執行步驟 (Execution Steps)

當使用者要求「產生 git commit」或「幫我 commit」時，請遵循以下步驟：

### 1. 狀態與差異分析
- 執行 `git status` 檢視目前的暫存與未暫存狀態。
- 執行 `git diff` 或 `git diff --cached` 閱讀變更的程式碼內容。

### 2. 撰寫 Commit Message 草稿
- 根據變更內容撰寫 Commit Message。
- 格式要求：
  - 第一行必須是簡明扼要的主旨（不超過 50 字）。
  - 若變更複雜，必須以條列式補充修改細節。
  - **語言限制**：全程使用台灣繁體中文。

### 3. 草稿確認 (Draft Confirmation)
- 在對話框中輸出草擬的 Commit Message 讓使用者檢視。
- 詢問：「這是為您草擬的 Commit Message，請問是否直接幫您進行 `git commit` 提交？」

### 4. 執行提交
- 取得使用者明確同意後，才執行 `git commit -m "..."`。
- 如果使用者原本未將檔案加入暫存區，請先詢問是否需要幫忙執行 `git add .`。

## 🛡️ 防護網建立原則 (Guardrails Setup)

- **禁止自動推送 (No Auto-Push)**：完成 commit 後，**絕對不可以**執行 `git push`，除非使用者後續另外給予明確指令。
- **草稿防護網**：嚴禁在未經使用者審閱草稿的情況下，直接執行 `git commit`。
- **語言防線**：嚴格遵守 `RULE[user_global]`，無論是分析過程還是產出的訊息，都不得混用簡體中文。
