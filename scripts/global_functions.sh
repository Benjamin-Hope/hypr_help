#!/bin/bash

function verify_file_exist_create()
{
    if [ ! -f $1 ]; then
        touch $1
    fi
}

function verify_directory_exist_create()
{
    if [ ! -d $1 ]; then
        mkdir -p $1
    fi
}

function verify_execute_cpp()
{
    echo -e "Compiling C++ file:\n $2 with output: $1"
    if [ ! -f "$1" ]; then
        g++ -std=c++17 "$2" -o "$1"
        chmod +x "$1"
    fi

}
