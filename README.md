# 三月花見社區｜工作公告欄

一個可公開分享的社區工作公告欄。任何拿到網站網址的人都可以查看公告；新增、編輯、勾選完成及封存工作都必須登入。共用工作資料儲存在後端資料庫。

## 工作狀態

- **待處理**：尚未指定負責職務。
- **處理中**：已指定負責職務。
- **已完成**：勾選工作卡即可標記完成；取消勾選後依是否已指定負責人回到「處理中」或「待處理」。

可指定物業經理、主委、副主委、監委、財委、機電委員、公關委員、環保委員、夜班人員、日班人員或清潔人員。每筆工作可記錄應完成日期、選填時間和備註；日期區間篩選依應完成日期，未選日期時顯示全部。

## 帳號與紀錄

管理員從「帳號管理」新增使用者信箱。初始密碼僅供首次登入，首次登入必須更改；密碼以加鹽雜湊保存，網站不會顯示密碼。管理員可以查看帳號清單、重設一般使用者密碼，並查看最近修改紀錄。修改紀錄會保存登入帳號、欄位、修改前後值和時間。

工作內容與公告可公開查看；管理帳號和修改紀錄需管理員登入。請勿在公告內容填入住戶電話、地址或其他私人資料。管理員密碼及初始密碼只設在後端秘密環境變數，不提交到 GitHub。

## 在 GitHub Pages 發布網站

1. 確認 `index.html` 位於專案根目錄。
2. 打開 GitHub 專案的 **Settings** → **Pages**。
3. 在 **Build and deployment** 的 **Source** 選 **Deploy from a branch**。
4. **Branch** 選 `main`，資料夾選 `/(root)`，按 **Save**。
5. 等 GitHub 完成部署後，回到 **Settings → Pages** 查看網站網址。通常是 `https://你的GitHub帳號.github.io/sanyue-huajian-community-tasks/`。

第一次設定 Pages 由你自行操作；提交原始碼不會自動替你啟用 Pages。之後提交 `index.html` 到 `main`，GitHub Pages 會自動更新網站。

## 共用資料 API

API 位於 `https://sanyue-huajian-tasks.agreeableflora1.chatgpt.site`。前端原始碼在 `index.html`；API Worker 原始碼在 `api/worker.js`。GitHub Pages 只負責前端，更新 `api/worker.js` 不會自動更新後端；後端部署、D1 schema 遷移和秘密環境變數需在 Sites 專案執行。
