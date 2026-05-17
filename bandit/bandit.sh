# Bandit challenges require you SSH to the following host and port,
# where you are then dropped in an interactive shell and asked to hunt down a password.
HOST=bandit.labs.overthewire.org
PORT=2220

# Level 0: https://overthewire.org/wargames/bandit/bandit0.html
# Level 0 is simple, SSH to the server so that you can attempt level 1.
ssh -p 2220 bandit0@bandit.labs.overthewire.org

# At level 0 you can find the password by listing directories and reading the readme.
ls -lah && cat readme
