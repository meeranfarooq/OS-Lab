# Basic Linux Commands

## Setup (Windows)

```powershell
wsl --install -d Ubuntu
```

Keep a username and password.

## Navigation and files

```bash
man ls
pwd
ls
cd ~
cd ..

mkdir folder_name
cd folder_name
touch file_name.txt
echo "This is my try at Linux." > file_name.txt
cat file_name.txt

rm file_name.txt
rmdir folder_name

clear
exit

ls -l
```

## Permissions

```bash
chmod +x file_name.txt
chmod 775 file_name.txt
```

| Permission | Value |
|------------|-------|
| read       | 4     |
| write      | 2     |
| execute    | 1     |

Try removing write permission with `chmod`, then open the file in vim or nano to see the effect.

## Editors

**vim**

```bash
vim file_name.txt
```

Press `i` to edit, then `Esc`, type `:wq`, press Enter. Verify with `cat`.

**nano**

```bash
nano file1.txt
```

Edit, then `Ctrl+O`, Enter, `Ctrl+X`. Verify with `cat`.

## Creating and running a shell script

```bash
nano file3.sh
chmod +x file3.sh
./file3.sh        # or: bash file3.sh
```

## Comparison operators

| Operator | Meaning                  |
|----------|--------------------------|
| `-eq`    | Equal to                 |
| `-ne`    | Not equal to             |
| `-gt`    | Greater than             |
| `-lt`    | Less than                |
| `-ge`    | Greater than or equal to |
| `-le`    | Less than or equal to    |
