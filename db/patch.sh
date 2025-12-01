#!/bin/sh

if [ $# -lt 1 ]; then
	echo "Usage: $0 last_version"
	echo "Example: bash patch.sh 1.0.0-25112600"
	exit 1
fi

pluginName="emr-jiwa"

version="$1"

if [ "$version" == "" ]; then	
	if [ -f /var/log/simpel-plugins-$pluginName-latest.txt ]; then
		version=`cat /var/log/simpel-plugins-$pluginName-latest.txt`
	fi	
fi

if [ "$version" == "test" ]; then
	if [ -f /var/log/simpel-plugins-$pluginName-test.txt ]; then
		version=`cat /var/log/simpel-plugins-$pluginName-test.txt`
	else
		version=""
	fi
fi

if [ "$version" == "" ]; then
	# ubah sesuai dgn versi package
	version="1.0.0-25112600"
fi

echo "Latest Version: simpel-$pluginName-$version"

lastVersion=`echo $version | cut -d \- -f 1`
mayor=`echo $lastVersion | cut -d \. -f 1`
minor=`echo $lastVersion | cut -d \. -f 2`
patch=`echo $lastVersion | cut -d \. -f 3`
lastBuild=`echo $version | cut -d \- -f 2`

advance=`rpm -qa SIMpelAdvance`
pass="S!MRSGos2"
if [ -f /var/tmp/simgos2/db/pass.new ]; then
	pass=`cat /var/tmp/simgos2/db/pass.new`
else 
	if [ -f ../../pass.new ]; then
		pass=`cat ../../pass.new`
	fi
	if [ -f ../../../db/pass.new ]; then
		pass=`cat ../../../db/pass.new`
	fi
fi
if ! [ "$advance" = "" ]; then
   pass="S!Mp3l@dv4nc3"
fi

cat > /var/tmp/my.cnf <<-EOF
[client]
host=127.0.0.1
port=3306
user=root
password=$pass
EOF

isConnect=`mysql --defaults-extra-file=/var/tmp/my.cnf < test.sql`
status=`echo $isConnect | grep 'STATUS' | sed 's/STATUS //g'` 

if [ "$status" != "OK" ]; then
	exit 0
fi

versionLatest="$lastVersion"
buildLatest="$lastBuild"

fr="1.*"
sudo rm -rf $fr

printversion="0"

mayors=`ls -vd *`
for may in $mayors
do
	if [ -f $may ]; then
		continue
	fi
	if [ $may -ge $mayor ]; then
		cd $may
		minors=`ls -vd *`
		for min in $minors
		do
			if [ -f $min ]; then
				continue
			fi
			if [ $min -ge $minor ] || [ $min == 0 ]; then
				cd $min
				patchs=`ls -vd *`
				for p in $patchs
				do
					if [ -f $p ]; then
						continue
					fi
					if [ $p -ge $patch ] || [ $p == 0 ]; then
						versionLatest="$may.$min.$p"
						if [ "$versionLatest" = "$lastVersion" ]; then
							printversion="1"
						fi
						if [ "$printversion" = "1" ]; then
							echo "========================================"
							echo "Version: $versionLatest"
							echo "========================================" 
						fi
						cd $p
						builds=`ls -vd *`
						for b in $builds
						do
							if [ -f $b ]; then
								continue
							fi
							if [ $b -gt $lastBuild ]; then
								buildLatest="$b"
								echo "## Build: $b"
								cd $b
								sqls=`ls`
								for sql in $sqls
								do
									echo "--------> SQL: $sql"
									mysql --defaults-extra-file=/var/tmp/my.cnf < $sql
								done
								cd ..
							fi
						done
						if [ "$printversion" = "1" ]; then
							echo ""
						fi
						cd ..
					fi
					if [ "$versionLatest" = "$lastVersion" ]; then
						minor="0"
						patch="0"
					fi
				done
				cd ..
			fi
		done
		cd ..
	fi
done

cat > /var/log/simpel-plugins-$pluginName-test.txt <<-EOF
$versionLatest-$buildLatest
EOF

cat > /var/log/simpel-plugins-$pluginName-latest.txt <<-EOF
$versionLatest-$buildLatest
EOF

rm -Rf /var/tmp/my.cnf