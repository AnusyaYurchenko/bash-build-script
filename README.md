# Bash Build Script

This is a beginner-friendly Bash scripting project.

The project uses a Bash script to create a simple build process. The script reads the project version from `source/changelog.md`, asks the user if they want to continue, and then copies files from the `source` folder into the `build` folder.

The file `secretinfo.md` is intentionally not copied because it represents sensitive information.

## Project Structure

```text
bash-build-script/
├── build/
├── source/
│   ├── about.md
│   ├── changelog.md
│   └── secretinfo.md
├── script.sh
└── README.md
```

## What This Script Does

1. Prints a welcome message.
2. Reads the first line from `source/changelog.md`.
3. Gets the project version number.
4. Asks the user if they want to continue.
5. Copies normal files from the `source` folder into the `build` folder.
6. Skips `source/secretinfo.md`.
7. Shows the final files inside the `build` folder.

## Skills Practiced

* Bash scripting
* Working with the command line
* Using variables
* Reading user input
* Using arrays
* Using `if / else` conditions
* Using a `for` loop
* Copying files with `cp`
* Reading file content with `head`
* Protecting sensitive files from being copied

## How to Run the Project

Give the script permission to run:

```bash
chmod +x script.sh
```

Run the script:

```bash
./script.sh
```

When the script asks if you want to continue, type:

```text
1
```

## Example Output

```text
Welcome!
🔥 You are building version 11.2.3
Do you want to continue? Type 1 to continue. Type 0 to exit.
1
✅ OK
source/about.md
Copying source/about.md
source/changelog.md
Copying source/changelog.md
source/secretinfo.md
🔒 Not copying source/secretinfo.md
Build version 11.2.3 contains:
about.md changelog.md
```

## Important Note

The file `secretinfo.md` contains only fake test data.

Real passwords, API keys, tokens, or private information should never be uploaded to GitHub.

## About This Project

This project focuses on Bash scripting. The files inside the `source` folder are simple test files used to check how the script copies files into the `build` folder.

The main focus of the project is the Bash script logic.
