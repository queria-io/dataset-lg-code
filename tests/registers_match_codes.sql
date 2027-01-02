with codes as (select * from {{ ref('mart_lg_code') }}),
pref as (select * from {{ ref('prefectures') }}),
five as (select * from {{ ref('cities5') }}),
six as (select * from {{ ref('cities6') }})

select c.lg_code
from codes as c
left join pref as p on p.id = c.pref_code
where p.title is distinct from c.prefecture
   or not regexp_full_match(p.id, '[0-9]{2}')

union all

select c.lg_code
from (select * from codes where code_type in ('municipality', 'ward')) as c
full outer join five as f on f.id = c.lg_code_5
full outer join six as s on s.id = c.lg_code
where c.lg_code is null or f.id is null or s.id is null
   or not regexp_full_match(f.id, '[0-9]{5}')
   or not regexp_full_match(s.id, '[0-9]{6}')
   or s.title is distinct from f.title
   or not contains(s.title, c.city)
