-- 大力素食客人 QR 落單：Supabase 一次性設定
-- 用法：Supabase Dashboard → SQL Editor → 貼上全份 → Run。
-- 設計：public.menu_data 單行（id=1），data jsonb 存 {menu, hiddenCats}。
-- 權限（RLS）：客人（anon）只可 select；登入後台（authenticated）可 select + update id=1。
-- 冇 insert/delete policy，即係網頁改唔到行數、刪唔到資料。
-- 注意：任何 authenticated 用戶都改得餐牌，所以只開後台帳戶俾自己人，
-- 並喺 Dashboard → Authentication → Sign In / Providers 關閉公開註冊（Allow new users to sign up = off），
-- 後台帳戶喺 Authentication → Users 手動 Add user（email + 密碼）建立。

create table if not exists public.menu_data (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.menu_data enable row level security;

revoke all on table public.menu_data from anon, authenticated;
grant select on table public.menu_data to anon;
grant select, update on table public.menu_data to authenticated;

drop policy if exists "menu_data anon read" on public.menu_data;
drop policy if exists "menu_data authenticated read" on public.menu_data;
drop policy if exists "menu_data authenticated update" on public.menu_data;

drop policy if exists "menu_data public read" on public.menu_data;
create policy "menu_data public read"
  on public.menu_data for select
  to public
  using (true);

create policy "menu_data anon read"
  on public.menu_data for select
  to anon
  using (true);

create policy "menu_data authenticated read"
  on public.menu_data for select
  to authenticated
  using (true);

create policy "menu_data authenticated update"
  on public.menu_data for update
  to authenticated
  using (id = 1)
  with check (id = 1);

create or replace function public.set_menu_data_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists menu_data_updated_at on public.menu_data;
create trigger menu_data_updated_at
  before update on public.menu_data
  for each row execute function public.set_menu_data_updated_at();

-- 種子餐牌（由 menu-data.js DEFAULT_MENU 生成：213 款，火鍋類收埋）。
-- on conflict do nothing：今次升級重跑會用213款完整餐牌覆蓋舊36款種子；之後後台改餐牌唔好再重跑。
insert into public.menu_data (id, data)
values (1, $dali$
{
  "menu": [
    {
      "code": "1605",
      "name": "菠蘿咕嚕肉(含蛋)",
      "price": 85,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "1611",
      "name": "欖角蜜糖烤叉燒",
      "price": 85,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/1611.jpg"
    },
    {
      "code": "1617",
      "name": "京都牛柳(含蛋)",
      "price": 89,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "1619",
      "name": "西檸鴨片(含蛋)",
      "price": 85,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/1619.jpg"
    },
    {
      "code": "1625",
      "name": "蜜汁脆蟮(含蛋)",
      "price": 98,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/1625.jpg"
    },
    {
      "code": "1629",
      "name": "金牌砂薑鹽焗雞",
      "price": 85,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/1629.jpg"
    },
    {
      "code": "1651",
      "name": "豉汁雞卷唐生菜(含蛋)",
      "price": 85,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/1651.jpg"
    },
    {
      "code": "6075",
      "name": "沙爹粉絲豬柳",
      "price": 83,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/6075.jpg"
    },
    {
      "code": "6076",
      "name": "XO粉絲大蝦(辣)",
      "price": 83,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "6810",
      "name": "咖喱薯仔羊腩(辣含奶)",
      "price": 83,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "6812",
      "name": "咖哩薯仔魚蛋(辣含奶)",
      "price": 83,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "8012",
      "name": "蜜椒薯仔牛肉粒(辣)",
      "price": 83,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/8012.jpg"
    },
    {
      "code": "8014",
      "name": "蜜椒薯仔豬柳片(辣)",
      "price": 83,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "8016",
      "name": "咕嚕猴頭菇(含蛋)",
      "price": 98,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "8017",
      "name": "胡椒湯支竹雲耳豬肚(辣含奶)",
      "price": 83,
      "cat": "廚師推介",
      "mods": [],
      "img": "images/8017.jpg"
    },
    {
      "code": "8073",
      "name": "菠蘿咕嚕鴨片(含蛋)",
      "price": 85,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "1603",
      "name": "麻婆豆腐(辣)",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1613",
      "name": "豉汁黃花魚",
      "price": 88,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1621",
      "name": "粟米班腩(含蛋)",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1628",
      "name": "南乳吊燒琵琶鴨",
      "price": 99,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1638",
      "name": "味菜炒牛柳",
      "price": 89,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1639",
      "name": "松子糖醋黃花魚",
      "price": 98,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1685",
      "name": "麻辣汁麻婆豆腐(辣)",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1803",
      "name": "上湯豆腐雲吞6粒(含蛋)",
      "price": 92,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1806",
      "name": "魚香茄子(辣)",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1821",
      "name": "雲吞滑雞6粒(含蛋)",
      "price": 92,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1822",
      "name": "支竹北菇羊腩",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1859",
      "name": "醬爆牛丸時菜(辣)",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1862",
      "name": "金菇蟹肉扒時菜",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1866",
      "name": "鮑魚生菜",
      "price": 90,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1873",
      "name": "醬爆魚蛋茄子(辣)",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1913",
      "name": "四季豆雲耳炒靈芝菇",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1915",
      "name": "腰果百合西芹蝦仁",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1961",
      "name": "淮山雲耳百合冬菇",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1965",
      "name": "淮山雲耳蚝仔",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8007",
      "name": "南乳芋頭扣肉",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8021",
      "name": "麻辣汁味菜炒蚝仔",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8030",
      "name": "蜜汁叉燒生菜",
      "price": 93,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8046",
      "name": "菠蘿咕嚕魚柳(含蛋)",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8063",
      "name": "麵醬四季豆鮮竹",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8315",
      "name": "欖菜肉崧四季豆",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8321",
      "name": "豬肉片扒菜心",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8877",
      "name": "芫荽蚝仔豆腐",
      "price": 83,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8885",
      "name": "紅燒豆腐鮮竹",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "8889",
      "name": "豆腐火腩",
      "price": 80,
      "cat": "精美小菜",
      "mods": []
    },
    {
      "code": "1000",
      "name": "羅漢上素",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1003",
      "name": "雜菌扒時菜",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1010",
      "name": "竹笙北菇西蘭花",
      "price": 98,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1600",
      "name": "千層扒時菜(炸腐皮做)",
      "price": 85,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1601",
      "name": "紅燒北菇豆腐",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1614",
      "name": "薑蓉生菜雞脯",
      "price": 90,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1688",
      "name": "豉汁豆腐鰻魚",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1815",
      "name": "豉汁南瓜鰻魚",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1817",
      "name": "椰汁香芋鮮竹(含奶)",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1829",
      "name": "豉汁涼瓜豆腐",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1830",
      "name": "支竹豆腐油追(含蛋)",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1850",
      "name": "清炒時菜",
      "price": 68,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1852",
      "name": "薑茸炒時菜",
      "price": 68,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1868",
      "name": "上湯鮮竹浸時菜",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1900",
      "name": "腰果西芹三菇雞柳",
      "price": 83,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1911",
      "name": "鮮百合炒菜心苗",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "6816",
      "name": "豉汁涼瓜鰻魚",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": [],
      "img": "images/6816.jpg"
    },
    {
      "code": "6880",
      "name": "椰汁南瓜鰻魚(含奶)",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "8032",
      "name": "紅燒茄子猴頭菇",
      "price": 98,
      "cat": "精美小菜(天然食材)",
      "mods": [],
      "img": "images/8032.jpg"
    },
    {
      "code": "8074",
      "name": "麵醬枝竹豆腐",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "8863",
      "name": "椰汁芋頭南瓜(含奶)",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "8886",
      "name": "茄子鰻魚",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1552",
      "name": "香芋素仙班 (芋頭魚)",
      "price": 88,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "1560",
      "name": "酥炸鮮蝦雲吞8粒(含蛋)",
      "price": 80,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "1562",
      "name": "脆皮乳豬件",
      "price": 95,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "1563",
      "name": "即炸春卷3條",
      "price": 36,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "8040",
      "name": "即炸春卷",
      "price": 36,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "1502",
      "name": "粟米豆腐羹(碗) (含蛋)",
      "price": 60,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1503",
      "name": "粟米豆腐羹(窩) (含蛋)",
      "price": 110,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1504",
      "name": "紅燒三絲翅(碗)",
      "price": 70,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1505",
      "name": "紅燒三絲翅(窩)",
      "price": 128,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1506",
      "name": "酸辣三絲翅(碗) (辣)",
      "price": 70,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1507",
      "name": "酸辣三絲翅(窩) (辣)",
      "price": 128,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1512",
      "name": "竹笙三絲翅(碗)",
      "price": 80,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1513",
      "name": "竹笙三絲翅(窩)",
      "price": 148,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1518",
      "name": "冬陰功雲吞6粒(辣含蛋)",
      "price": 106,
      "cat": "翅湯羹",
      "mods": [],
      "img": "images/1518.jpg"
    },
    {
      "code": "1519",
      "name": "老火湯(細碗)",
      "price": 25,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1520",
      "name": "老火湯(大碗)",
      "price": 50,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1521",
      "name": "老火湯(窩)",
      "price": 90,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1819",
      "name": "魚翅雲吞6粒(含蛋)",
      "price": 106,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "0600",
      "name": "🍜 大力車仔麵 (三餸一麵起)",
      "price": 15,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1050",
      "name": "葡汁焗四蔬(含奶) (需時30分鐘)",
      "price": 88,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1101",
      "name": "葡汁焗海鮮飯(含蛋奶) (需時30分鐘)",
      "price": 98,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1200",
      "name": "羅漢上素飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1201",
      "name": "麻婆豆腐飯(辣)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1202",
      "name": "紅燒豆腐飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1203",
      "name": "鮮竹豆腐飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1206",
      "name": "咕嚕排骨飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1208",
      "name": "咖哩薯仔雜菜飯(辣含奶)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1209",
      "name": "豆腐火腩飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1210",
      "name": "粟米火腿豆腐飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1211",
      "name": "魚香茄子飯(辣)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1212",
      "name": "涼瓜油追飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1214",
      "name": "時菜鰻魚飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1216",
      "name": "時菜三寶飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1217",
      "name": "時菜雜燴飯 (肉片/牛肉/雞/蠔)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1218",
      "name": "豉汁南瓜排骨飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1219",
      "name": "金牌鹽焗雞飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1220",
      "name": "黑椒牛柳飯(辣含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1223",
      "name": "涼瓜鰻魚飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1224",
      "name": "粟米鱈魚飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1228",
      "name": "鮮茄鮮竹飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1230",
      "name": "葡汁牛肉飯(含奶)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1234",
      "name": "枝竹火腩飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1263",
      "name": "豆腐班腩飯(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1302",
      "name": "咸魚雞粒炒飯(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1304",
      "name": "楊州炒飯(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1307",
      "name": "欖菜火腿粒炒飯(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1309",
      "name": "咸魚香芋腿粒炒飯(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1311",
      "name": "福建炒飯(含蛋)",
      "price": 88,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1315",
      "name": "松子蟹肉炒飯(含蛋)",
      "price": 88,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1316",
      "name": "XO蟹肉腿粒炒飯(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1329",
      "name": "香椿松子菜心炒飯(含蛋)",
      "price": 88,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1351",
      "name": "銀芽三絲炒麵(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1352",
      "name": "羅漢齋炒麵(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1358",
      "name": "乾燒炆伊(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1361",
      "name": "涼瓜鰻魚炒麵(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1362",
      "name": "豉椒雜燴炒河 (肉片/牛肉/雞/蠔)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1363",
      "name": "魚香茄子炆伊麵(辣含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1373",
      "name": "味菜牛絲炒麵(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1389",
      "name": "時菜枝竹豆腐炒河",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1391",
      "name": "沙爹豬柳炒河",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1393",
      "name": "黑椒牛丸炒麵(辣含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1395",
      "name": "豉椒牛肉炒麵(含蛋)",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1397",
      "name": "時菜豬柳炒河粉",
      "price": 78,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1450",
      "name": "羅漢齋湯生麵(碗) (含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1451",
      "name": "羅漢齋湯生麵(窩) (含蛋)",
      "price": 108,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1464",
      "name": "雲吞湯生麵(碗)4粒(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1465",
      "name": "雲吞湯生麵(窩)8粒(含蛋)",
      "price": 108,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1466",
      "name": "淨雲吞(碗)8粒(含蛋)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1467",
      "name": "淨雲吞(窩)16粒(含蛋)",
      "price": 108,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1484",
      "name": "時菜魚蛋湯河(碗)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "1485",
      "name": "時菜魚蛋湯河(窩)",
      "price": 108,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "0205",
      "name": "絲苗白飯 (碗)",
      "price": 15,
      "cat": "粉麵飯類",
      "mods": []
    },
    {
      "code": "0601",
      "name": "羅漢齋飯 (午餐)",
      "price": 45,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0602",
      "name": "涼瓜豆腐飯 (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0603",
      "name": "咕嚕排骨飯(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0605",
      "name": "魚香茄子飯(辣) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0606",
      "name": "時菜三寶飯(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0608",
      "name": "黑椒牛柳飯(辣含蛋) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0609",
      "name": "粟米鱈魚飯(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0610",
      "name": "鮮茄鮮竹飯 (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0611",
      "name": "麻婆豆腐飯(辣) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0612",
      "name": "豆腐火腩飯 (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0613",
      "name": "葡汁薯仔牛肉飯(含奶) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0614",
      "name": "咖哩薯仔鰻魚飯(辣含奶) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0615",
      "name": "涼瓜油追飯(含蛋) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0616",
      "name": "南瓜鰻魚飯 (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0617",
      "name": "咖哩香芋薯仔飯(辣含奶) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0618",
      "name": "鮮茄炒蛋飯(含蛋) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0619",
      "name": "南乳芋頭鮮竹飯 (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0631",
      "name": "羅漢齋炒麵(含蛋) (午餐)",
      "price": 65,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0632",
      "name": "茄子腐球炆米線 (午餐)",
      "price": 65,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0634",
      "name": "豉椒牛肉炒麵(含蛋) (午餐)",
      "price": 68,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0636",
      "name": "楊州炒飯(含蛋) (午餐)",
      "price": 68,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0641",
      "name": "上湯雲吞(碗) 8粒(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0642",
      "name": "雲吞米線(碗) 4粒(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0648",
      "name": "雲吞生麵(碗) 4粒(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": []
    },
    {
      "code": "0351",
      "name": "支竹北菇湯河粉(碗) (下午茶)",
      "price": 35,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0352",
      "name": "沙爹牛肉湯米線(碗) (下午茶)",
      "price": 38,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0354",
      "name": "豆腐腐球飯 (下午茶)",
      "price": 40,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0355",
      "name": "支竹火腩飯 (下午茶)",
      "price": 40,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0357",
      "name": "咖哩薯仔豬柳飯 (下午茶)",
      "price": 42,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0358",
      "name": "南瓜鮮竹飯 (下午茶)",
      "price": 42,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0359",
      "name": "涼瓜排骨飯(含蛋) (下午茶)",
      "price": 42,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0361",
      "name": "支竹油追飯(含蛋) (下午茶)",
      "price": 40,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0362",
      "name": "時菜鰻魚飯 (下午茶)",
      "price": 42,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0366",
      "name": "葡汁薯仔火腩飯(含奶) (下午茶)",
      "price": 42,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0368",
      "name": "北菇豆腐飯 (下午茶)",
      "price": 40,
      "cat": "下午茶",
      "mods": []
    },
    {
      "code": "0501",
      "name": "大齋鹵味 (咖哩/蠔油/酸甜/腎/鴨)",
      "price": 55,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "0502",
      "name": "細齋鹵味 (咖哩/蠔油/酸甜/腎)",
      "price": 35,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "0503",
      "name": "素鴨",
      "price": 38,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "0505",
      "name": "壽桃包半打 (需預訂)",
      "price": 60,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "0525",
      "name": "外賣生雲吞12粒(含蛋)",
      "price": 50,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "0702",
      "name": "凍奶茶",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0704",
      "name": "凍檸檬茶",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0705",
      "name": "汽水 (可樂/忌廉/雪碧/芬達)",
      "price": 15,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0708",
      "name": "茶位 (每位)",
      "price": 5,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0710",
      "name": "白豆漿 (凍)",
      "price": 18,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0711",
      "name": "凍咖啡",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0712",
      "name": "凍檸檬可樂",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0713",
      "name": "咸檸檬雪碧",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0714",
      "name": "紅豆冰",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0715",
      "name": "椰汁紅豆冰",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0716",
      "name": "黑麥汁(樽裝)",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "0717",
      "name": "無酒精啤酒",
      "price": 20,
      "cat": "各式飲品",
      "mods": []
    },
    {
      "code": "9801甲",
      "name": "2人套 $298 (甲)",
      "price": 298,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅(碗)、支竹北菇素火腩、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、絲苗白飯"
    },
    {
      "code": "9802乙",
      "name": "2人餐 $298 (乙)",
      "price": 298,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅(碗)、魚香茄子(辣)、菠蘿素咕嚕肉(含蛋)、沙爹魷魚蠔仔時菜、絲苗白飯"
    },
    {
      "code": "9803A",
      "name": "4人餐 $538 (A)",
      "price": 538,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅、菠蘿素咕嚕肉(含蛋)、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、支竹北菇素火腩、南乳羅漢上素豆腐、絲苗白飯"
    },
    {
      "code": "9805C",
      "name": "6人餐 $738 (C)",
      "price": 738,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、素鮑魚生財、蜜椒薯仔牛肉粒(辣)、支竹北菇素火腩、菠蘿素咕嚕肉(含蛋)、粟米素班腩(含蛋)、絲苗白飯"
    },
    {
      "code": "9806E",
      "name": "8人餐 $988 (E 大碟上)",
      "price": 988,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、素鮑魚生財、蜜椒薯仔牛肉粒(辣)、支竹北菇素火腩、菠蘿咕嚕肉(含蛋)、粟米素班腩(含蛋)、絲苗白飯"
    },
    {
      "code": "9807F",
      "name": "10人餐 $1188 (F 大碟上)",
      "price": 1188,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、素鮑魚生財、支竹北菇素火腩、蜜椒薯仔牛肉粒(辣)、菠蘿素咕嚕肉(含蛋)、粟米素班腩(含蛋)、招牌素鹽焗雞、絲苗白飯、咸魚雞粒炒飯(含蛋)"
    },
    {
      "code": "9808G",
      "name": "12人餐 $1388 (G 大碟上)",
      "price": 1388,
      "cat": "多人套餐",
      "mods": [],
      "desc": "套餐內容：黃耳富貴素翅、欖角蜜糖烤素叉燒、沙爹魷魚蠔仔時菜、素鮑魚生財、支竹北菇素火腩、蜜椒薯仔牛肉粒(辣)、菠蘿素咕嚕肉(含蛋)、粟米素班腩(含蛋)、招牌素鹽焗雞、南乳羅漢上素豆腐、絲苗白飯、乾燒炆伊(含蛋)、咸魚雞粒炒飯(含蛋)"
    },
    {
      "code": "8800",
      "name": "🍲 任飲任食火鍋 (2小時)",
      "price": 160,
      "cat": "火鍋類",
      "mods": [],
      "img": "images/8800.jpg"
    },
    {
      "code": "8810",
      "name": "火鍋-雲吞 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8811",
      "name": "火鍋-生雞蛋 (隻)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8812",
      "name": "火鍋-響鈴 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8813",
      "name": "火鍋-烏冬 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8820",
      "name": "火鍋-魚腐 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8821",
      "name": "火鍋-牛丸 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8822",
      "name": "火鍋-魚蛋 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8823",
      "name": "火鍋-蟹柳 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8824",
      "name": "火鍋-羊腩 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8825",
      "name": "火鍋-大蝦 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8826",
      "name": "火鍋-鮑魚 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8827",
      "name": "火鍋-腩肉 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8828",
      "name": "火鍋-豬肚 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8829",
      "name": "火鍋-魷魚 (件)",
      "price": 0,
      "cat": "火鍋類",
      "mods": []
    }
  ],
  "hiddenCats": [
    "火鍋類"
  ]
}
$dali$::jsonb)
on conflict (id) do update set data = excluded.data;

-- 核對：應該見到 1 行、213 款、hiddenCats 含「火鍋類」。
select id,
       jsonb_array_length(data -> 'menu') as menu_items,
       data -> 'hiddenCats' as hidden_cats,
       updated_at
from public.menu_data;
