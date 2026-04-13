#!/bin/bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
nvm install node

curl -sS https://webi.sh/golang | sh; \
source ~/.config/envman/PATH.env

## pyenv
curl -sS https://webi.sh/pyenv | sh; \
source ~/.config/envman/PATH.env

## psql
curl -sS https://webi.sh/psql | sh; \
source ~/.config/envman/PATH.env

## LSd
curl -sS https://webi.sh/lsd | sh; \
source ~/.config/envman/PATH.env

## RipGrep
curl -sS https://webi.sh/rg | sh; \
source ~/.config/envman/PATH.env

## Bat
curl -sS https://webi.sh/bat | sh; \
source ~/.config/envman/PATH.env
