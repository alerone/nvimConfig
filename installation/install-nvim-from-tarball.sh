
mkdir $HOME/nvim
tar xfv $HOME/Descargas/nvim-linux*
mv $HOME/Descargas/nvim-linux*/* $HOME/nvim
echo 'export PATH="$HOME/nvim/bin:$PATH"' >> $HOME/.bashrc
echo 'alias vi=nvim' >> $HOME/.bashrc
echo 'alias vim=nvim' >> $HOME/.bashrc
