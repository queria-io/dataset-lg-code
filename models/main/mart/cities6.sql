select code.lg_code as id, names.title
from {{ ref('stg_lg_code') }} as code
join {{ ref('cities5') }} as names on code.lg_code_5 = names.id
where code.code_type in ('municipality', 'ward')
