大力素食客人 QR 落單網頁（正式版）
==================================

架構
----
- 客人頁 + 後台：GitHub Pages https://mightyvegetarian.github.io/
  （repository 名要係 mightyvegetarian.github.io，檔案放 repo 根目錄）
- 餐牌資料：Supabase project https://inkqmsbhtkijrewcbtdb.supabase.co
  public.menu_data 單行（id=1，data jsonb = {menu, hiddenCats}）
- 客人頁公開讀取（anon 只可 select）；後台 admin.html 用 Supabase Auth
  email/password 登入後先可 update（RLS 把關）。
- menu-data.js 入面嘅 publishable key 係公開 key，放網頁係正常設計；
  絕對唔好將 secret / service_role key 放入任何網頁檔案或者 GitHub。

檔案
----
index.html          客人落單頁（左分類、搜尋、購物車、WhatsApp 落單）
admin.html          後台（登入後改餐牌、分類開關、儲存去 Supabase）
menu-data.js        Supabase 設定 + 後備/種子餐牌 + 共用讀寫函數
supabase-setup.sql  Supabase 一次性設定（建表 + RLS + 種子餐牌）
images/             餸相（檔名 images/編號.jpg，冇相自動綠色佔位）
.nojekyll           GitHub Pages 直接出檔案，唔經 Jekyll 處理

點運作
------
1. 每張枱一個 QR code，網址尾加枱號，例如 61 枱：
   https://mightyvegetarian.github.io/?t=61
   （亦支援 ?table=61 同 ?枱=61；第一批枱號 61、62、63、64、65）
2. 客人掃 QR 開網頁，左邊揀分類、搜尋菜名/編號、加減數量、揀口味。
   火鍋類預設收埋（hiddenCats），後台開返先見到。
3. 撳「WhatsApp 落單」跳去公司 WhatsApp 6110 1490，訊息預先打好：
   61枱
   1611 欖角蜜糖烤叉燒 ×2 少辣
   合計 $170
4. 客人喺 WhatsApp 撳埋「傳送」先算落單；姐姐見到編號照編號入 POS。
   網頁唔會直接寫入 POS，客人接觸唔到 POS 同舖頭網絡。
5. 開頁先出本機後備餐牌，再向 Supabase 攞最新版；連唔到就用後備版，
   頁底會寫明。後台改完儲存，客人重新開頁就見到新餐牌。

首次上線步驟（順序做）
----------------------
1. Supabase Dashboard → SQL Editor，貼上 supabase-setup.sql 全份 Run。
   核對結果：1 行、213 款、hiddenCats 含「火鍋類」。
2. Supabase Dashboard → Authentication → Users → Add user，
   開後台帳戶（email + 密碼，密碼自己定，唔好俾人）。
3. Authentication 設定關閉公開註冊（Allow new users to sign up = off），
   因為任何登入用戶都改得餐牌，只可以有自己人帳戶。
4. GitHub 開 repository「mightyvegetarian.github.io」（公開），
   將呢個資料夾所有檔案（連 images/、.nojekyll）上傳去根目錄。
5. Repository Settings → Pages → Source 揀 main 分支 / (root)，儲存。
6. 等 Pages 出網址 https://mightyvegetarian.github.io/，
   自己手機試：?t=61 開頁、揀餸、跳 WhatsApp 訊息格式；
   開 admin.html 登入、改一款價錢儲存、客人頁重新整理睇有冇同步；
   試完改返啱價錢。
7. 試晒先逐張枱生成 QR 印出嚟（61–65 枱先）。

餐牌資料（重要）
----------------
種子/後備餐牌由 POS V77 預設餐牌抽出：12 類、每類 3 款、共 213 款，
唔係完整餐牌，可能同舖頭現行菜式、價錢有出入。
正式俾客人用之前，鋒少要喺後台核對同補齊完整餐牌。
頁底已寫明「菜式同價錢以店內餐牌為準」；正式收費以 POS 為準。

後台用法
--------
- 網址：https://mightyvegetarian.github.io/admin.html
- 登入後可改：餸名、價錢、編號、分類、相片路徑、加餸、刪餸、
  分類開關（例如火鍋開返/收埋）、重新載入雲端、還原預設（撳儲存先生效）、
  匯出餐牌 JSON（備份）。
- 儲存即寫入 Supabase；儲存失敗會顯示原因，唔會扮成功。
- 登入 session 只存喺嗰個瀏覽器分頁，閂分頁要再登入。
- 定期匯出 JSON 備份；改大餐牌之前先匯出一次。

餸相
----
- 相片放 images/，檔名用編號：images/1611.jpg；後台亦可填其他相片路徑/網址。
- 有相顯示相，冇相綠色佔位，唔會爛圖；可以逐款慢慢加。
- 相片用自己影嘅相；建議正方形、闊約 600px、JPG，檔案唔好太大。
- 加相要上傳去 GitHub repository 先會喺正式網址見到。

安全
----
- 客人頁只有餐牌同公開 WhatsApp 號碼，冇客人資料、密碼、IP、後台資料。
- RLS：anon 只讀；authenticated 只可 update id=1 嗰行，唔可以加行/刪行。
- 後台密碼由 Supabase Auth 驗證，唔寫死喺網頁；全程 HTTPS。
- 唔好開公開註冊；後台帳戶只俾自己人；密碼唔好同其他帳戶重用。
- publishable key 公開冇問題；secret/service_role key 永遠唔好放上網頁/GitHub。

2027-01-02：完整213款餐牌（火鍋15款隱藏，客人見198款）；車仔麵揀粉/湯/至少三餸；客人版冇口味掣，自由備註；WhatsApp落單後彈窗已落單清空/未落單繼續更改；qr/table-61.png 至 table-65.png。Flickr 29張同213款冇完全對到，0張配入；老火湯唔用固定相。
