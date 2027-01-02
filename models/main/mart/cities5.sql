-- 同名の場合は都道府県を、同じ都道府県内にも同名がある場合は5桁コードも添える。
select
    lg_code_5 as id,
    case
        when count(*) over (partition by prefecture, city) > 1
            then prefecture || city || '（' || lg_code_5 || '）'
        when count(*) over (partition by city) > 1 then prefecture || city
        else city
    end as title
from {{ ref('stg_lg_code') }}
where code_type in ('municipality', 'ward')
