# Copy Spotlight Images Bat Script
- When run, this script grabs all the previous, current, and future windows lockscreen images cached by Windows Spotlight
- The script was built as a result of testing my mini claude code agent
- Nothing needs to be changed from system to system, as it automatically grabs the user's profile name by checking the appropriate system variable
    - This profile name is used to locate the folder where those images are kept
- Additionally, the script will create a new folder in the same directory where the script is located
    - The folder will be called Spotlight-Images
- It grabs everything that Windows Spotlight has cached, so you can go through and view and delete the ones you don't want