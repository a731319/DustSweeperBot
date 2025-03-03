#!/bin/bash

export GIT_COMMITTER_NAME="DustBot"
export GIT_COMMITTER_EMAIL="a731319@gmail.com"
export GIT_AUTHOR_NAME="DustBot"
export GIT_AUTHOR_EMAIL="a731319@gmail.com"

dates=(
  "2025-03-03T12:34:56"
  "2025-03-10T14:10:00"
  "2025-03-21T09:00:00"
  "2025-04-02T15:05:00"
  "2025-04-14T13:45:00"
  "2025-04-28T11:30:00"
  "2025-05-03T16:15:00"
  "2025-05-09T18:00:00"
  "2025-05-14T09:45:00"
  "2025-05-20T14:20:00"
  "2025-05-25T12:00:00"
  "2025-05-31T17:10:00"
)

for date in "${dates[@]}"
do
  echo "// commit made on $date" >> main.py
  git add .
  GIT_COMMITTER_DATE="$date" git commit --date "$date" -m "Update on $date"
done
