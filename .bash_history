mkdir c-elf-assignments
touch main.c
touch main.o
touch math_utils.c
touch math_utils.h
touch math_utils.o
vim main.c
vim main.o
rm main.o
ls
rm math_utils.o
ls
mv main.c /c-elf-assignments
rm main.c 
rm math_utils.c
rm math_utils.h 
ls
cd c-elf-assignments/
touch main.c
touch math_utils.c
touch math_utils.h
vim main.c
vim math_utils.c
vim math_utils.h
gcc -c main.c
gcc -c math_utils.c
gcc main.o math_utils.o -o square_prog
nm main.o
nm math_utils.o
nm square_prog
objdump -d main.o
objdump -d math_utils.o
objdump -d square_prog
readelf -h main.o
readelf -h math_utils.o
readelf -h square_prog
readelf -S main.o
readelf -S math_utils.o
readelf -S square_prog
git init
git add .
git commit -m "Elf assignments"
git branch -M main
git remote add origin https://github.com/Whoisani21/c_elf_homework.git
git push -u origin main
mkdir os-processes
cd os-processes/
touch assignment1.c
touch assignment2.c
touch assignment3.c
touch assignment4.c
touch assignment5.c
vim assignment1.c
vim assignment2.c
vim assignment3.c
vim assignment4.c
vim assignment5.c
git init
git add .
git commit -m "initial commit"
git config --global user.email "ani.mkhitaryan1.y@gmail.com"

git commit -m "initial commit"
git branch -M main
git remote add origin https://github.com/Whoisani21/os-processes.git
git push -u origin main
mkdir lab1
cd
cp /srv/shared/tasks.txt ./lab1/
ls
cd lab1/
cat tasks.txt 
touch parent.c
touch child.c
vim parent.c
vim child.c
vim parent.c
rm child.c
ls
rm parent.c
ls
touch parent.c
vim parent.c
vim child.c
touch trial.c
vim trial.c
vim parent.c
vim trial.c
rm trial.c
ls
vim child.c
vim parent.c
touch report_lab1.txt
vim parent.c
vim report_lab1.txt
gcc -E child.c -o child.i 
gcc -c child.c -o child.o 
nm child.o
gcc child.o -o childgcc child.o -o chi
gcc child.o -o child 
nm child
readelf -h child
obdjump -d child | less
objdump -d child | less
vim parent.c
vim report_lab1.txt
ls
vim child.c
gcc parent.c -o parent
./parent
gcc child.c -o child
./child
