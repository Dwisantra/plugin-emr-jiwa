#!/bin/sh

if [ ! -d /var/www/html/simpel-plugins/simrsgosv2/plugins ]; then
    sudo mkdir -p /var/www/html/simpel-plugins/simrsgosv2/plugins
fi

if [ ! -d /var/www/html/simpel-plugins/simrsgosv2/plugins/$1 ]; then
    cd /var/www/html/simpel-plugins/simrsgosv2/plugins
    sudo git clone https://git.simpel.web.id/simpel-development/plugins/$1.git
fi