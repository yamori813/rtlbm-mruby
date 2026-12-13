#!/bin/sh

BEARSSL=bearssl-0.6

cd work

if [ ! -d ${BEARSSL}-host ]; then

mkdir ${BEARSSL}-host

tar -zxf ${BEARSSL}.tar.gz -C ${BEARSSL}-host --strip-components 1

fi

if [ ! -d ${BEARSSL}-host/build/brssl ]; then
cd ${BEARSSL}-host
make
cd ..
fi

curl https://curl.se/ca/cacert.pem > cacert.pem

${BEARSSL}-host/build/brssl ta cacert.pem > cacert.h
