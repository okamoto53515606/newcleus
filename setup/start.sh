#!/usr/bin/env bash
# セットアップ画面（http://localhost:3001）の起動スクリプト。
#
# why: 配置場所が環境ごとに異なるため、自分の位置から setup ディレクトリを解決する。
#      これでどのディレクトリから実行しても同じように動く。
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# why: dev (Turbopack) は初回コンパイルが重く、低スペック環境で固まりやすい。
#      build 済み成果物を next start で配信することで起動を一瞬にする。
# why: nvm の node/npm は ~/.bashrc で PATH に入るため、先に読み込む。
source "${HOME}/.bashrc" 2>/dev/null || true
cd "${SCRIPT_DIR}" || exit 1
npm run start
