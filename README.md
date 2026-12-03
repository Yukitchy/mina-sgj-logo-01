# Sick Guide Japan ロゴ10案（ChatGPT描き下ろし）
絵と文字は ChatGPT の画像生成（codex）で描いたものをそのまま使い、形は変えていない。
- 生成: `tools/gen.sh <番号> [追加指示]` → gen/N.png（案の中身は tools/concepts.tsv）
- 切り分け: `python3 tools/split.py 1 2 …` → out/（ロックアップ・単体マーク・16/32/180・OG画像）
- ボード: `python3 tools/build.py` → index.html と 1/〜10/
