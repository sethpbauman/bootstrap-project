Run the script to create a new folder for a new project. Does not work if folder already exists.

Helpful commands for committing to GitHub when you're ready:

1. create orphan branch w/ no commit history
git checkout --orphan main

2. add and commit files. -m flag is for message, passes the commit message directly
git add .
git commit -m "Initial commit"

3. Link local repo to GitHub
git remote add origin <link-here>

4. Sets the orphan as the default branch.
git push -u origin main