MOVE cinacaja\cncj.log cncj.log
RD /S /Q cinacaja
REM Retrieving Löve2D
CURL -o love.zip -LG "https://github.com/love2d/love/releases/download/11.5/love-11.5-win64.zip"
REM Unzipping Löve2D
TAR -xf love.zip
DEL love.zip
RENAME "love-11.5-win64" cinacaja
CD cinacaja
DEL changes.txt
DEL game.ico
DEL love.ico
DEL readme.txt
REM Retrieving Cinacaja...
CURL -o prog.zip -LG "https://github.com/Retha-the-dwarf/cinacaja/archive/refs/heads/main.zip"
REM Unzipping Cinacaja...
TAR -xf prog.zip
DEL prog.zip
REM Generating cinacaja.love...
TAR -acf cinacaja.zip -C "cinacaja-main/cinacaja" *
RENAME cinacaja.zip cinacaja.love
RD /S /Q "cinacaja-main"
REM Creating executable...
COPY /b love.exe+cinacaja.love cinacaja.exe
DEL cinacaja.love
DEL love.exe
DEL lovec.exe
CD ..
Echo Installed Cinacaja.>>cncj.log
MOVE cncj.log cinacaja/cncj.log
REM Installation complete!
