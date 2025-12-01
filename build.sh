#!/bin/sh

if [ "$1" = "" ]; then
    exit 0
fi

pluginName="$1"

echo "Patch Database $pluginName"
cd db
chmod +x patch.sh
bash patch.sh test

# aktif di webapps
cd ../../../

echo "Build Package plugins $pluginName"

chmod +x build.sh
./build.sh plugin $pluginName
yes | cp application/SIMpel/packages/classic/$pluginName.js application/build/production/SIMpel/packages/classic/$pluginName.js

echo "Remove Cache"
rm -Rf webservice/data/cache/*

cd plugins/$pluginName