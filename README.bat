REM Run this to install Cinacaja.
rm -r cinacaja
echo "Retrieving Löve2D..."
curl -o love.zip -LG "https://github.com/love2d/love/releases/download/11.5/love-11.5-win64.zip"
echo "Unzipping Löve2D..."
tar -xf love.zip
rm love.zip
rename "love-11.5-win64" cinacaja
cd cinacaja
echo "Retrieving Cinacaja..."
curl -o prog.zip -LG "https://github.com/Retha-the-dwarf/cinacaja/archive/refs/heads/main.zip"
echo "Unzipping Cinacaja..."
tar -xf prog.zip
rm prog.zip
echo "Generating cinacaja.love..."
tar -acf cinacaja.zip -C "cinacaja-main/cinacaja" *
rename cinacaja.zip cinacaja.love
rm -r "cinacaja-main"
echo "Creating executable..."
copy /b love.exe+cinacaja.love cinacaja.exe
rm love.exe
rm lovec.exe
rm love.ico
echo "Install complete!"
cd ..
