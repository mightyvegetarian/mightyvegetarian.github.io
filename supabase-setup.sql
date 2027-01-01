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

-- 種子餐牌（由 menu-data.js DEFAULT_MENU 生成：36 款，火鍋類收埋）。
-- on conflict do nothing：重跑呢份 SQL 唔會覆蓋後台已改嘅餐牌。
insert into public.menu_data (id, data)
values (1, $dali$
{
  "menu": [
    {
      "code": "1611",
      "name": "欖角蜜糖烤叉燒",
      "price": 85,
      "cat": "廚師推介",
      "mods": []
    },
    {
      "code": "1605",
      "name": "菠蘿咕嚕肉(含蛋)",
      "price": 85,
      "cat": "廚師推介",
      "mods": [
        "走蛋",
        "汁分上"
      ]
    },
    {
      "code": "8016",
      "name": "咕嚕猴頭菇(含蛋)",
      "price": 98,
      "cat": "廚師推介",
      "mods": [
        "走蛋"
      ]
    },
    {
      "code": "8315",
      "name": "欖菜肉崧四季豆",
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
      "code": "1685",
      "name": "麻辣汁麻婆豆腐(辣)",
      "price": 83,
      "cat": "精美小菜",
      "mods": [
        "走辣"
      ]
    },
    {
      "code": "6816",
      "name": "豉汁涼瓜鰻魚",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": []
    },
    {
      "code": "1817",
      "name": "椰汁香芋鮮竹(含奶)",
      "price": 80,
      "cat": "精美小菜(天然食材)",
      "mods": [
        "走奶"
      ]
    },
    {
      "code": "8032",
      "name": "紅燒茄子猴頭菇",
      "price": 98,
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
      "code": "8040",
      "name": "即炸春卷",
      "price": 36,
      "cat": "香炸類",
      "mods": []
    },
    {
      "code": "1560",
      "name": "酥炸鮮蝦雲吞8粒(含蛋)",
      "price": 80,
      "cat": "香炸類",
      "mods": [
        "走蛋"
      ]
    },
    {
      "code": "1519",
      "name": "老火湯(細碗)",
      "price": 25,
      "cat": "翅湯羹",
      "mods": []
    },
    {
      "code": "1502",
      "name": "粟米豆腐羹(碗) (含蛋)",
      "price": 60,
      "cat": "翅湯羹",
      "mods": [
        "走蛋"
      ]
    },
    {
      "code": "1504",
      "name": "紅燒三絲翅(碗)",
      "price": 70,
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
      "code": "1200",
      "name": "羅漢上素飯",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": [
        "少飯"
      ]
    },
    {
      "code": "1201",
      "name": "麻婆豆腐飯(辣)",
      "price": 58,
      "cat": "粉麵飯類",
      "mods": [
        "走辣"
      ]
    },
    {
      "code": "601",
      "name": "羅漢齋飯 (午餐)",
      "price": 45,
      "cat": "午市套餐",
      "mods": [
        "少飯",
        "餸另上"
      ]
    },
    {
      "code": "603",
      "name": "咕嚕排骨飯(含蛋) (午餐)",
      "price": 50,
      "cat": "午市套餐",
      "mods": [
        "走蛋",
        "餸另上"
      ]
    },
    {
      "code": "605",
      "name": "魚香茄子飯(辣) (午餐)",
      "price": 48,
      "cat": "午市套餐",
      "mods": [
        "走辣",
        "餸另上"
      ]
    },
    {
      "code": "351",
      "name": "支竹北菇湯河粉(碗) (下午茶)",
      "price": 35,
      "cat": "下午茶",
      "mods": [
        "餸另上"
      ]
    },
    {
      "code": "352",
      "name": "沙爹牛肉湯米線(碗) (下午茶)",
      "price": 38,
      "cat": "下午茶",
      "mods": [
        "餸另上"
      ]
    },
    {
      "code": "354",
      "name": "豆腐腐球飯 (下午茶)",
      "price": 40,
      "cat": "下午茶",
      "mods": [
        "餸另上"
      ]
    },
    {
      "code": "501",
      "name": "大齋鹵味 (咖哩/蠔油/酸甜/腎/鴨)",
      "price": 55,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "502",
      "name": "細齋鹵味 (咖哩/蠔油/酸甜/腎)",
      "price": 35,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "503",
      "name": "素鴨",
      "price": 38,
      "cat": "齋鹵味",
      "mods": []
    },
    {
      "code": "708",
      "name": "茶位 (每位)",
      "price": 5,
      "cat": "各式飲品",
      "mods": [
        "玄米茶",
        "桂花烏龍茶",
        "菊花",
        "玫瑰花",
        "普洱",
        "香片",
        "鐵觀音",
        "水仙",
        "壽眉",
        "自備茶葉/飲品"
      ]
    },
    {
      "code": "702",
      "name": "凍奶茶",
      "price": 20,
      "cat": "各式飲品",
      "mods": [
        "走奶",
        "少甜",
        "少冰"
      ]
    },
    {
      "code": "704",
      "name": "凍檸檬茶",
      "price": 20,
      "cat": "各式飲品",
      "mods": [
        "少甜",
        "少冰"
      ]
    },
    {
      "code": "9801甲",
      "name": "2人套 $298 (甲)",
      "price": 298,
      "cat": "多人套餐",
      "mods": []
    },
    {
      "code": "9803A",
      "name": "4人餐 $538 (A)",
      "price": 538,
      "cat": "多人套餐",
      "mods": []
    },
    {
      "code": "9808G",
      "name": "12人餐 $1388 (G 大碟上)",
      "price": 1388,
      "cat": "多人套餐",
      "mods": []
    },
    {
      "code": "8800",
      "name": "🍲 任飲任食火鍋 (2小時)",
      "price": 160,
      "cat": "火鍋類",
      "mods": []
    },
    {
      "code": "8810",
      "name": "火鍋-雲吞 (件)",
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
    }
  ],
  "hiddenCats": [
    "火鍋類"
  ]
}
$dali$::jsonb)
on conflict (id) do nothing;

-- 核對：應該見到 1 行、36 款、hiddenCats 含「火鍋類」。
select id,
       jsonb_array_length(data -> 'menu') as menu_items,
       data -> 'hiddenCats' as hidden_cats,
       updated_at
from public.menu_data;
