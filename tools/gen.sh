#!/bin/zsh
# 1案をcodex(ChatGPT画像生成)で描く: tools/gen.sh <番号> [追加指示]
cd ~/mina-sgj-logo-01
n=$1; line=$(grep "^$n	" tools/concepts.tsv); slug=$(echo $line|cut -f2); desc=$(echo $line|cut -f3)
P="BRIEF: You are designing a logo for 'Sick Guide Japan', a website for English-speaking tourists who get sick while traveling in Japan (which pharmacy medicine to buy, when to see a doctor). It must feel calm, trustworthy and a little friendly, never childish or scary. Main color is green around #0E7A5F, with white and a dark ink color #1D2522; at most one small accent color. Flat vector style, clean shapes, no gradients, no photo, no 3D, no drop shadows. Avoid AI-looking glossy illustration.

TASK: Use your built-in image generation tool to create ONE landscape image (white background, not transparent) and save it as gen/$n.png.
Layout of the image (two separate groups with lots of white space between them):
- TOP group: a horizontal logo lockup = the character mark on the left, and the wordmark text 'Sick Guide Japan' on the right, in one line, in a clean modern sans-serif (not rounded). The spelling must be exactly: Sick Guide Japan.
- BOTTOM group, centered: the same character mark alone, simplified so it still reads at 16px (favicon version), no text.
No other text anywhere. No Japanese characters, no taglines, no labels.
CHARACTER MARK: $desc
$2"
codex exec --skip-git-repo-check --sandbox workspace-write "$P" > gen/$n.log 2>&1
ls -la gen/$n.png
