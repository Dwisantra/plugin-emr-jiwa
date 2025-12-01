# From command
appName=$1
target=../deploys/$appName/var/www/html/production
webapps=$target/webapps

cp -Rf simrsgosv2/application/build/production/SIMpel/packages/classic/$2.js $webapps/application/SIMpel/packages/classic
cp -Rf simrsgosv2/plugins/$2/be/$2.php.dist $webapps/webservice/config/autoload/plugins
cp -Rf simrsgosv2/plugins/$2/be/$2.config.php $webapps/webservice/config/plugins
cp -Rf simrsgosv2/plugins/$2/be/ $webapps/webservice/plugins/$2
rm -rf $webapps/webservice/plugins/$2/$2.config.php
rm -rf $webapps/webservice/plugins/$2/$2.php
rm -rf $webapps/webservice/plugins/$2/$2.php.dist
cp -Rf simrsgosv2/plugins/$2/reports/* $webapps/webservice/reports/plugins

cp -Rf simrsgosv2/plugins/$2/db/* $target/plugins/$2
cp -Rf simrsgosv2/plugins/$2/CHANGELOG.md $webapps/plugins/$2
