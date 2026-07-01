mkdir 
gh repo clone alerone/nvimConfig ~/.config/nvim
sudo apt install dos2unix
find ~/.config/nvim -type f ! \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" -o -name "*.gif" \) -exec dos2unix {} \;


