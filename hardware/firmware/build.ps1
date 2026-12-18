$cc='S:\Xilinx\2025.2\gnu\riscv\nt\bin\riscv64-unknown-elf'
& "$cc-gcc.exe" -march=rv32im -mabi=ilp32 -ffreestanding -fno-pic -nostdlib -msmall-data-limit=0 -Os "-Wl,--no-relax,--build-id=none" -T rv.ld test.c -o test.elf
if($LASTEXITCODE -ne 0){throw 'GCC error'}
& "$cc-objcopy.exe" -O binary test.elf test.bin
& "$cc-objdump.exe" -d test.elf | Set-Content test.asm -Encoding ascii
if(-not (Select-String -Path test.asm -SimpleMatch "00010000 <_start>:" -Quiet)){throw "Unexpected start"}; Get-Content test.asm -First 13; Get-ChildItem *.bin | Select-Object Name,Length
