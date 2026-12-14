#!/bin/bash
#This is a script to start server and TablePlus

USER=$USER

echo "Welcome $USER! starting php server and TablePlus"

php artisan serve &

tableplus &