#!/bin/bash

echo "Welcome!"

firstline=$(head -n 1 source/changelog.md)
read -a splitfirstline <<< "$firstline"
version=${splitfirstline[1]}

echo "🔥 You are building version $version"
echo "Do you want to continue? Type 1 to continue. Type 0 to exit."

read versioncontinue

if [ "$versioncontinue" -eq 1 ]; then
  echo "✅ OK"

  for filename in source/*; do
    echo "$filename"

    if [ "$filename" == "source/secretinfo.md" ]; then
      echo "🔒 Not copying $filename"
    else
      echo "Copying $filename"
      cp "$filename" build/
    fi
  done

  echo "Build version $version contains:"
  ls build/
else
  echo "🎉 Please come back when you are ready"
fi
