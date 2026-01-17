#!/bin/bash
cd ~/code/sponsorblock/safari-extension || exit

curl -L -o ../temp.zip \
  $(curl -s https://api.github.com/repos/ajayyy/SponsorBlock/releases/latest | \
    jq -r '.assets[] | select(.name | contains("Safari")) | .browser_download_url')

rm -rf ./*
unzip -o ../temp.zip -d .
rm ../temp.zip

echo "✓ Updated Safari extension to latest release"
