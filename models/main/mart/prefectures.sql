select pref_code as id, prefecture as title
from {{ ref('stg_lg_code') }}
where code_type = 'prefecture'
