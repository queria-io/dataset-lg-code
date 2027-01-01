"""dbt ビルド + メタデータ生成パイプライン。"""

import json
from pathlib import Path

from dbt.cli.main import dbtRunner

from shared.fetch import download


def main():
    # Both sheets must come from the same edition of the workbook.
    url, = json.loads(Path("scripts/inputs.json").read_bytes())["https"]
    if not url.startswith("https://www.soumu.go.jp/main_content/"):
        raise ValueError("Unexpected workbook URL")
    workbook = Path("data/local_government_code.xlsx")
    workbook.parent.mkdir(exist_ok=True)
    download(url, workbook, timeout=60)
    dbt = dbtRunner()

    result = dbt.invoke(["deps"])
    if not result.success:
        raise SystemExit("dbt deps failed")

    result = dbt.invoke(["build"])
    if not result.success:
        raise SystemExit("dbt build failed")

    result = dbt.invoke(["docs", "generate"])
    if not result.success:
        raise SystemExit("dbt docs generate failed")


if __name__ == "__main__":
    main()
