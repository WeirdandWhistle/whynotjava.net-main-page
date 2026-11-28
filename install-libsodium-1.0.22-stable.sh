#!/bin/bash
echo "This installs libsodium version 1.0.22."
echo "Make sure this is what you want."
sleep 1
echo "Starting in 3..."
sleep 1
echo "Starting in 2..."
sleep 1
echo "Starting in 1..."
sleep 1

cd /tmp

echo "Dowloading..."
curl -# -OLS https://download.libsodium.org/libsodium/releases/libsodium-1.0.22-stable.tar.gz

echo "Extracting..."
tar -xvzf libsodium-1.0.22-stable.tar.gz

cd libsodium-1.0.22-stable

echo "Configureing..."
./configure

echo "Compiling..."
make

echo "Testing..."
make check

echo "Installing..."
echo "If this fails runs sudo make install in /tmp/libsodium-1.0.22-stable"
sudo make install
