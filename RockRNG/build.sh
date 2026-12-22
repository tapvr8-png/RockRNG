#!/bin/bash
rm -f RockRNG.love RockRNG RockRNG-Windows.zip
zip -9 -r RockRNG.love main.lua sprites/   # list your game files/folders here
cat /usr/bin/love RockRNG.love > RockRNG && chmod +x RockRNG
cat RockRNG-Windows/love.exe RockRNG.love > RockRNG-Windows/RockRNG.exe
zip -r RockRNG-Windows.zip RockRNG-Windows
echo "Done! Ready to upload RockRNG-Windows.zip!"

