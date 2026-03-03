#!/bin/sh

backup_folder="minecraft"
dest="changeme" # Change this value to use your destination directory
day=$(date +%A)
archive_file="$day-$backup_folder.tar.gz"

cd /opt && tar zcvf $dest/$archive_file $backup_folder
