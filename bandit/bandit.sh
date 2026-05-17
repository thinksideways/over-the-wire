# Bandit challenges require you SSH to the following host and port,
# where you are then dropped in an interactive shell and asked to hunt down a password.
HOST=bandit.labs.overthewire.org
PORT=2220

# Level 0: https://overthewire.org/wargames/bandit/bandit0.html
# Level 0 is simple, SSH to the server so that you can attempt level 1.
ssh -p 2220 bandit0@bandit.labs.overthewire.org

# At level 0 you can find the password by listing directories and reading the readme.
ls -lah && cat readme

# Level 1: https://overthewire.org/wargames/bandit/bandit1.html
# Level 1 is simple too, the password is held in a text file called "-" which can be read via
# cat if you prepend the file name with a current directory denotation.
ssh -p 2220 bandit1@bandit.labs.overthewire.org
ls -lah && cat ./-

# Level 2: https://overthewire.org/wargames/bandit/bandit2.html
# Level 2 can be solved with the same `cat ./<filename>` trick as level 1 and a \ before each space in the file name
ssh -p 2220 bandit2@bandit.labs.overthewire.org
ls -lah && cat ./--spaces\ in\ this\ filename-- 

# Level 3: https://overthewire.org/wargames/bandit/bandit2.html
# Level 3 introduces a file name that begins with "..." which can confuse your shell depending on how you try to reference it.
ssh -p 2220 bandit3@bandit.labs.overthewire.org
ls -lah && cat "...Hiding-From-You"
