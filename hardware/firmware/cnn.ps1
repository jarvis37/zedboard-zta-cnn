$cc='S:\Xilinx\2025.2\gnu\riscv\nt\bin\riscv64-unknown-elf'
& "$cc-gcc.exe" -march=rv32im -mabi=ilp32 -ffreestanding -fno-pic -nostdlib -msmall-data-limit=0 -O3 -funroll-loops "-Wl,--no-relax,--build-id=none" -T rv.ld cnn.c -o cnn.elf
if($LASTEXITCODE -ne 0){throw 'GCC error'}
& "$cc-objcopy.exe" -O binary cnn.elf cnn.bin
& "$cc-objdump.exe" -d cnn.elf | Set-Content cnn.asm -Encoding ascii
if(-not (Select-String -Path cnn.asm -SimpleMatch "00010000 <_start>:" -Quiet)){throw "Unexpected start"}; Get-Content cnn.asm -First 13; Get-ChildItem *.bin | Select-Object Name,Length
