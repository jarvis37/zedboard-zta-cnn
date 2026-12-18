$cc='S:\Xilinx\2025.2\gnu\aarch32\nt\gcc-arm-none-eabi\bin\arm-none-eabi'
& "$cc-gcc.exe" -O3 -mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard -marm -ffreestanding -fno-strict-aliasing -nostdlib -T arm.ld boot.S timed.c -lgcc -o timed.elf
if($LASTEXITCODE -ne 0){throw 'ARM build failed'}
& "$cc-objdump.exe" -d timed.elf | Set-Content timed.asm -Encoding ascii
& "$cc-size.exe" timed.elf
