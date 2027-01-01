/* 大力素食餐牌共用資料（正式版）
   正式餐牌存喺 Supabase public.menu_data 單行（id=1，data jsonb）：
   { "menu": [...], "hiddenCats": [...] }
   客人頁 index.html 公開讀取（anon 只可 select，RLS 保護）；
   後台 admin.html 用 Supabase Auth email/password 登入後先可 update。
   下面 DEFAULT_MENU 係後備/種子餐牌：連唔到 Supabase 時客人頁照出到餐牌，
   亦係 supabase-setup.sql 首次 seed 嘅來源。
   publishable key 係公開 key，放喺網頁係正常設計，靠 RLS 把關；
   絕對唔好將 secret/service_role key 放入任何網頁檔案。 */
var SUPABASE_URL = "https://inkqmsbhtkijrewcbtdb.supabase.co";
var SUPABASE_PUBLISHABLE_KEY = "sb_publishable_o9vPhohVJrI5N2lbY3y1GA__v3mQATW";
var DALI_MENU_KEY = "dali_menu_override_v1";
var DEFAULT_MENU = [{"code": "1611", "name": "欖角蜜糖烤叉燒", "price": 85, "cat": "廚師推介", "mods": []}, {"code": "1605", "name": "菠蘿咕嚕肉(含蛋)", "price": 85, "cat": "廚師推介", "mods": ["走蛋", "汁分上"]}, {"code": "8016", "name": "咕嚕猴頭菇(含蛋)", "price": 98, "cat": "廚師推介", "mods": ["走蛋"]}, {"code": "8315", "name": "欖菜肉崧四季豆", "price": 83, "cat": "精美小菜", "mods": []}, {"code": "8063", "name": "麵醬四季豆鮮竹", "price": 83, "cat": "精美小菜", "mods": []}, {"code": "1685", "name": "麻辣汁麻婆豆腐(辣)", "price": 83, "cat": "精美小菜", "mods": ["走辣"]}, {"code": "6816", "name": "豉汁涼瓜鰻魚", "price": 80, "cat": "精美小菜(天然食材)", "mods": []}, {"code": "1817", "name": "椰汁香芋鮮竹(含奶)", "price": 80, "cat": "精美小菜(天然食材)", "mods": ["走奶"]}, {"code": "8032", "name": "紅燒茄子猴頭菇", "price": 98, "cat": "精美小菜(天然食材)", "mods": []}, {"code": "1552", "name": "香芋素仙班 (芋頭魚)", "price": 88, "cat": "香炸類", "mods": []}, {"code": "8040", "name": "即炸春卷", "price": 36, "cat": "香炸類", "mods": []}, {"code": "1560", "name": "酥炸鮮蝦雲吞8粒(含蛋)", "price": 80, "cat": "香炸類", "mods": ["走蛋"]}, {"code": "1519", "name": "老火湯(細碗)", "price": 25, "cat": "翅湯羹", "mods": []}, {"code": "1502", "name": "粟米豆腐羹(碗) (含蛋)", "price": 60, "cat": "翅湯羹", "mods": ["走蛋"]}, {"code": "1504", "name": "紅燒三絲翅(碗)", "price": 70, "cat": "翅湯羹", "mods": []}, {"code": "0600", "name": "🍜 大力車仔麵 (三餸一麵起)", "price": 15, "cat": "粉麵飯類", "mods": []}, {"code": "1200", "name": "羅漢上素飯", "price": 58, "cat": "粉麵飯類", "mods": ["少飯"]}, {"code": "1201", "name": "麻婆豆腐飯(辣)", "price": 58, "cat": "粉麵飯類", "mods": ["走辣"]}, {"code": "601", "name": "羅漢齋飯 (午餐)", "price": 45, "cat": "午市套餐", "mods": ["少飯", "餸另上"]}, {"code": "603", "name": "咕嚕排骨飯(含蛋) (午餐)", "price": 50, "cat": "午市套餐", "mods": ["走蛋", "餸另上"]}, {"code": "605", "name": "魚香茄子飯(辣) (午餐)", "price": 48, "cat": "午市套餐", "mods": ["走辣", "餸另上"]}, {"code": "351", "name": "支竹北菇湯河粉(碗) (下午茶)", "price": 35, "cat": "下午茶", "mods": ["餸另上"]}, {"code": "352", "name": "沙爹牛肉湯米線(碗) (下午茶)", "price": 38, "cat": "下午茶", "mods": ["餸另上"]}, {"code": "354", "name": "豆腐腐球飯 (下午茶)", "price": 40, "cat": "下午茶", "mods": ["餸另上"]}, {"code": "501", "name": "大齋鹵味 (咖哩/蠔油/酸甜/腎/鴨)", "price": 55, "cat": "齋鹵味", "mods": []}, {"code": "502", "name": "細齋鹵味 (咖哩/蠔油/酸甜/腎)", "price": 35, "cat": "齋鹵味", "mods": []}, {"code": "503", "name": "素鴨", "price": 38, "cat": "齋鹵味", "mods": []}, {"code": "708", "name": "茶位 (每位)", "price": 5, "cat": "各式飲品", "mods": ["玄米茶", "桂花烏龍茶", "菊花", "玫瑰花", "普洱", "香片", "鐵觀音", "水仙", "壽眉", "自備茶葉/飲品"]}, {"code": "702", "name": "凍奶茶", "price": 20, "cat": "各式飲品", "mods": ["走奶", "少甜", "少冰"]}, {"code": "704", "name": "凍檸檬茶", "price": 20, "cat": "各式飲品", "mods": ["少甜", "少冰"]}, {"code": "9801甲", "name": "2人套 $298 (甲)", "price": 298, "cat": "多人套餐", "mods": []}, {"code": "9803A", "name": "4人餐 $538 (A)", "price": 538, "cat": "多人套餐", "mods": []}, {"code": "9808G", "name": "12人餐 $1388 (G 大碟上)", "price": 1388, "cat": "多人套餐", "mods": []}, {"code": "8800", "name": "🍲 任飲任食火鍋 (2小時)", "price": 160, "cat": "火鍋類", "mods": []}, {"code": "8810", "name": "火鍋-雲吞 (件)", "price": 0, "cat": "火鍋類", "mods": []}, {"code": "8812", "name": "火鍋-響鈴 (件)", "price": 0, "cat": "火鍋類", "mods": []}];
var DEFAULT_HIDDEN_CATS = ["火鍋類"];

function daliNormalizeMenuData(data){
  if(!data || !Array.isArray(data.menu) || !Array.isArray(data.hiddenCats)) return null;
  var seen = {}, menu = [], i, it, mods, j;
  for(i=0;i<data.menu.length;i++){
    it = data.menu[i];
    if(!it || typeof it.code !== "string" || !it.code.trim() ||
       typeof it.name !== "string" || !it.name.trim() ||
       typeof it.cat !== "string" || !it.cat.trim() ||
       typeof it.price !== "number" || !isFinite(it.price) || it.price < 0) return null;
    if(seen[it.code]) return null;
    seen[it.code] = true;
    mods = [];
    if(Array.isArray(it.mods)){
      for(j=0;j<it.mods.length;j++)
        if(typeof it.mods[j] === "string" && it.mods[j].trim()) mods.push(it.mods[j].trim());
    }
    var clean = {code: it.code.trim(), name: it.name.trim(), price: it.price,
                 cat: it.cat.trim(), mods: mods};
    if(typeof it.img === "string" && it.img.trim()) clean.img = it.img.trim();
    menu.push(clean);
  }
  var hidden = [];
  for(i=0;i<data.hiddenCats.length;i++)
    if(typeof data.hiddenCats[i] === "string" && data.hiddenCats[i].trim() &&
       hidden.indexOf(data.hiddenCats[i].trim()) < 0) hidden.push(data.hiddenCats[i].trim());
  if(!menu.length) return null;
  return {menu: menu, hiddenCats: hidden};
}
function daliDefaultMenuData(){
  return {menu: JSON.parse(JSON.stringify(DEFAULT_MENU)),
          hiddenCats: DEFAULT_HIDDEN_CATS.slice()};
}
/* 本機後備：後台成功讀/寫雲端時會同步一份入 localStorage，
   客人頁連唔到 Supabase 就用呢份；冇就用 DEFAULT_MENU。 */
function daliLoadMenu(){
  try{
    var raw = localStorage.getItem(DALI_MENU_KEY);
    if(raw){
      var o = daliNormalizeMenuData(JSON.parse(raw));
      if(o) return o;
    }
  }catch(e){}
  return daliDefaultMenuData();
}
function daliSaveMenu(menu, hiddenCats){
  try{ localStorage.setItem(DALI_MENU_KEY, JSON.stringify({menu:menu, hiddenCats:hiddenCats})); }catch(e){}
}
function daliResetMenu(){ try{ localStorage.removeItem(DALI_MENU_KEY); }catch(e){} }

function daliFetchWithTimeout(url, options, ms){
  if(typeof AbortController === "undefined") return fetch(url, options);
  var ctrl = new AbortController();
  var timer = setTimeout(function(){ ctrl.abort(); }, ms || 8000);
  options = options || {};
  options.signal = ctrl.signal;
  return fetch(url, options).then(function(r){ clearTimeout(timer); return r; },
                                  function(e){ clearTimeout(timer); throw e; });
}
function daliSupabaseHeaders(accessToken, extra){
  var h = {"apikey": SUPABASE_PUBLISHABLE_KEY};
  if(accessToken) h["Authorization"] = "Bearer " + accessToken;
  if(extra) for(var k in extra) h[k] = extra[k];
  return h;
}
function daliReadError(resp){
  return resp.text().then(function(t){
    var msg = "";
    try{
      var o = JSON.parse(t);
      msg = o.message || o.msg || o.error_description || o.error || o.hint || "";
    }catch(e){}
    var err = new Error(msg || ("HTTP " + resp.status));
    err.status = resp.status;
    throw err;
  });
}
/* 公開讀取最新餐牌；accessToken 可留空（客人頁用 anon 權限）。 */
function daliFetchRemoteMenu(accessToken){
  var url = SUPABASE_URL + "/rest/v1/menu_data?id=eq.1&select=data";
  return daliFetchWithTimeout(url, {headers: daliSupabaseHeaders(accessToken)}).then(function(resp){
    if(!resp.ok) return daliReadError(resp);
    return resp.json();
  }).then(function(rows){
    if(!Array.isArray(rows) || !rows.length) throw new Error("雲端未有餐牌資料（未行 supabase-setup.sql？）");
    var data = daliNormalizeMenuData(rows[0].data);
    if(!data) throw new Error("雲端餐牌格式唔啱");
    return data;
  });
}
/* 後台登入：Supabase Auth email/password。密碼只經 HTTPS 送去 Supabase，唔存喺網頁。 */
function daliAdminLogin(email, password){
  return daliFetchWithTimeout(SUPABASE_URL + "/auth/v1/token?grant_type=password", {
    method: "POST",
    headers: daliSupabaseHeaders(null, {"Content-Type": "application/json"}),
    body: JSON.stringify({email: email, password: password})
  }).then(function(resp){
    if(!resp.ok) return daliReadError(resp);
    return resp.json();
  }).then(daliSessionFromAuth);
}
function daliAdminRefresh(refreshToken){
  return daliFetchWithTimeout(SUPABASE_URL + "/auth/v1/token?grant_type=refresh_token", {
    method: "POST",
    headers: daliSupabaseHeaders(null, {"Content-Type": "application/json"}),
    body: JSON.stringify({refresh_token: refreshToken})
  }).then(function(resp){
    if(!resp.ok) return daliReadError(resp);
    return resp.json();
  }).then(daliSessionFromAuth);
}
function daliSessionFromAuth(o){
  if(!o || !o.access_token) throw new Error("登入回應唔完整");
  return {
    access_token: o.access_token,
    refresh_token: o.refresh_token || "",
    expires_at: o.expires_at || (Math.floor(Date.now()/1000) + (o.expires_in || 3600)),
    email: (o.user && o.user.email) || ""
  };
}
/* 後台儲存：登入後先做到（RLS：authenticated 只可 update id=1 嗰行）。 */
function daliAdminUpdateMenu(accessToken, menu, hiddenCats){
  var data = daliNormalizeMenuData({menu: menu, hiddenCats: hiddenCats});
  if(!data) return Promise.reject(new Error("餐牌資料唔完整，唔儲存"));
  return daliFetchWithTimeout(SUPABASE_URL + "/rest/v1/menu_data?id=eq.1", {
    method: "PATCH",
    headers: daliSupabaseHeaders(accessToken, {
      "Content-Type": "application/json",
      "Prefer": "return=representation"
    }),
    body: JSON.stringify({data: data})
  }).then(function(resp){
    if(!resp.ok) return daliReadError(resp);
    return resp.json();
  }).then(function(rows){
    if(!Array.isArray(rows) || rows.length !== 1)
      throw new Error("儲存唔到：雲端冇更新到任何一行（未行 SQL 或者登入過期）");
    return daliNormalizeMenuData(rows[0].data) || data;
  });
}
