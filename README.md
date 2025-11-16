# Pinbreak

## Server

The application architecture is as follows:
- `src/` will define the application code that serves a web server.
- The user will see a templated frontend using Askama.
- The front end should include isomorphic-git and clone a git remote.
- A left sidebar should be shown with a filetree, allowing the user to select a file.
- The currently selected file should be shown in the rest of the page, with filename at the top and contents in the center.
