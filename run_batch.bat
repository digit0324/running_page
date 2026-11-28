@echo off
cd /d D:\Repos\running_page
call conda activate runpage
python run_page\keep_sync.py 13020019277 Wangdi1994 --with-gpx --sync-types running
python run_page\gen_svg.py --from-db --title "dirungrid" --type github --athlete "wangdi" --special-distance 5 --special-distance2 10 --special-color yellow --special-color2 red --output assets\github.svg --use-localtime --min-distance 3
python run_page\gen_svg.py --from-db --title "dirunmap" --type grid --athlete "wangdi" --output assets\grid.svg --min-distance 3 --special-color yellow --special-color2 red --special-distance 5 --special-distance2 10 --use-localtime
python run_page\gen_svg.py --from-db --type circular --use-localtime
python run_page\gen_svg.py --from-db --type monthoflife --birth 1994-05 --special-distance 5 --special-distance2 10 --special-color #f9d367 --special-color2 #f0a1a8 --output assets\mol.svg --use-localtime --athlete "wangdi" --title "Runner Month of Life"
pnpm develop
