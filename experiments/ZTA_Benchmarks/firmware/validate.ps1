$cc='S:\Xilinx\2025.2\gnu\riscv\nt\bin\riscv64-unknown-elf'
& "$cc-gcc.exe" -march=rv32im -mabi=ilp32 -ffreestanding -fno-pic -nostdlib -msmall-data-limit=0 -fno-strict-aliasing -O3 -funroll-loops "-Wl,--no-relax,--build-id=none" -T rv.ld validate.c ../SW/apps/main/kernels/main.m.c -o validate.elf
if($LASTEXITCODE -ne 0){throw 'GCC error'}
& "$cc-objcopy.exe" -O binary validate.elf validate.bin
& "$cc-objdump.exe" -d validate.elf | Set-Content validate.asm -Encoding ascii
if(-not (Select-String -Path validate.asm -SimpleMatch "00010000 <_start>:" -Quiet)){throw "Unexpected start"}; Get-Content validate.asm -First 13; Get-ChildItem *.bin | Select-Object Name,Length
