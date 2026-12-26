set -e
shopt -s extglob

if [[ -z $1 ]]; then
    echo "no name passed"
else
    name=$1
    rm -rf $name
    rm -rf $name.zip
    mkdir $name
    cp -r ./!($name) $name
    rm -rf ./$name/common/.gitkeep
    zip -r ./$name.zip $name
    rm -rf $name
fi
