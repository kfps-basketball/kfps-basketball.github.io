# 光復盃籃球邀請賽網站

每年一個資料夾，共用同一個 GitHub Pages。資料夾對照、建置指令和新增年度的步驟見 `README.md`。

這個 repo 是公開的：不要寫入密碼、token、私人聯絡方式或未公開的個人資料。

## 合作方式

- 用繁體中文（台灣用語）回覆。
- **先看本機，同意後才上線。** 改完先讓使用者看畫面，明確同意後才 commit、推送到 `main`。推送到 `main` 就等於上線。
- 使用者可能用手機遠端操作，打不開本機網址。這時傳電腦版和手機版的截圖。
- 只改使用者要求的部分。發現其他該改的地方，先提出來，不要直接改。
- `2026/` 是去年的網站，保留原樣，不要修改。
- 缺圖片或資料時直接說缺什麼，不要自己編造。

## 修改與上線流程

1. `git pull`，確認是最新版，再從 `main` 開新分支。
2. 修改 `2027/`。
3. 預覽：在 `2027/` 執行 `npm run dev`，打開 http://localhost:5173/2027/ 。
4. 執行 `./scripts/build-all.sh`，確認所有年度都能建置。
5. 給使用者看，等對方同意。
6. Commit，合併到 `main`，推送。需要 `kfps-basketball` 這個 GitHub 帳號的權限。
7. 等 GitHub Actions 成功，再打開線上頁面確認內容。

直接開啟 `/2027/teams` 這類子頁面時，HTTP 狀態是 404 但畫面正常。這是 GitHub Pages 上單頁網站的做法（共用 `site/404.html`），不是錯誤。

## 2027 內容在哪裡改

| 內容 | 位置 |
| --- | --- |
| 參賽隊伍 | `src/data/teams.json` |
| 賽程、比分、最終排名 | `src/data/schedule.json` |
| 最新消息、首頁球員、統計數字、贊助商 | `src/pages/Home.tsx` |
| 賽制說明、PDF、海報 | `src/pages/EventInfo.tsx` |
| 球員名單 | `src/data/players.json` |
| 圖片與 PDF 檔案 | `public/` |
| 主色 | `tailwind.config.js` 的 `primary` |
| 分享預覽圖 | `public/share-preview-blue.jpg`，網址設定在 `index.html` |

### 參賽隊伍

- `division` 是 `grade4`、`grade5` 或 `grade6`。同一所學校參加幾個年級，就有幾筆資料。
- `logo` 是 `public/` 裡的檔名。設為 `null` 會改顯示校名前兩個字。
- 名單變動後，重新計算首頁的「參賽學校」：三個年級合併，重複的學校只算一次。
- 校徽要確認是**臺北市**的學校，很多校名在其他縣市也有。寬度至少 160 像素，處理後約 320 像素。

### 賽程與比分

- `published: false` 時顯示「賽程安排中」，改成 `true` 才會顯示賽程。
- **目前 `matches` 裡的對戰組合還是去年的。** 換成今年的賽程之前，不可以改成 `true`。
- `day` 是 1、2、3，對應 2027-01-15、01-16、01-17。
- 還沒比的場次，`scoreA` 和 `scoreB` 是 `null`；打完填數字。
- `rankings` 在最終排名確定前是 `null`。格式見 `src/types/schedule.ts`。
- 賽程確定後，更新首頁的「場次賽事」數字（目前的 37 是去年的）。

### PDF 與海報

把檔案放進 `public/`，再到 `EventInfo.tsx` 上方填入檔名（`documents` 的 `file`、`poster`）。值是 `null` 時，文件顯示「檔案準備中」，海報不顯示。

### 圖片

- 團體照是 `4th_grade.jpg`、`5th_grade.jpg`、`6th_grade_1.jpg`、`6th_grade_2.jpg`，寬 2000 像素，每張不超過約 800 KB。原始大檔不要放進 repo。
- 更換分享預覽圖時用新檔名，並更新 `index.html`，避免 LINE 和 Facebook 繼續顯示舊圖。尺寸是 1200×630。

## 還在等的資料（2027-01-01）

收到並上線後，從這裡刪掉。

- 今年的賽程
- 賽事秩序冊與對戰表 PDF
- 賽事海報
- 首頁球員的新照片（目前是去年的紅色球衣）
- 確認賽制說明是否和去年相同
- 各隊球員名單（點進學校目前顯示「此隊伍暫無球員資料」）
