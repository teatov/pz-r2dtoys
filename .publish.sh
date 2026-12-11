set -e

if [[ -z $1 ]]; then
    echo "no workshop mod path passed"
else
    path=$1
    rm -rf $path
    mkdir $path
    cp ./.workshop/* $path

    contentpath=$path/Contents/mods/r2dtoys
    mkdir -p $contentpath
    cp -r ./* $contentpath
fi
