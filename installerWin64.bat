rm -r cinacaja
REM Retrieving Löve2D...
curl -o love.zip -LG "https://github.com/love2d/love/releases/download/11.5/love-11.5-win64.zip"
REM Unzipping Löve2D...
tar -xf love.zip
rm love.zip
rename "love-11.5-win64" cinacaja
cd cinacaja
REM Retrieving Cinacaja...
curl -o prog.zip -LG "https://github.com/Retha-the-dwarf/cinacaja/archive/refs/heads/main.zip"
REM Unzipping Cinacaja...
tar -xf prog.zip
rm prog.zip
REM Generating cinacaja.love...
tar -acf cinacaja.zip -C "cinacaja-main/cinacaja" *
rename cinacaja.zip cinacaja.love
rm -r "cinacaja-main"
REM Creating executable...
copy /b love.exe+cinacaja.love cinacaja.exe
rm love.exe
rm lovec.exe
rm love.ico
cd ..
REM Install complete!
 
