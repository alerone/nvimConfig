mkdir ~/nvim
tar xfv ~/Descargas/nvim-linux*
mv ~/Descargas/nvim-linux*/* ~/nvim
echo 'export PATH="$HOME/nvim/bin:$PATH"' >> ~/.bashrc
echo 'alias vi=nvim' >> ~/.bashrc
echo 'alias vim=nvim' >> ~/.bashrc
