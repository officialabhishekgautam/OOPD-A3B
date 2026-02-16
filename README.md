# Open wsl/linux terminal in directory

# Install dependencies in program1.cpp & program2.cpp

sudo apt install libboost-all-dev

sudo apt install libsqlite3-dev

# Create make files for both program

# Build the program using Makefile

make -f P1.mk all

make -f P2.mk all

# Run program

./task_scheduler

./sqlite_program

# clear everything

make -f P1.mk clean

make -f P2.mk clean