$cc='S:\Xilinx\2025.2\gnu\aarch32\nt\gcc-arm-none-eabi\bin\arm-none-eabi'
& "$cc-gcc.exe" -O3 -mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard -marm -ffreestanding -fno-strict-aliasing -nostdlib -T arm.ld boot.S arm.c -lgcc -o arm.elf
if($LASTEXITCODE -ne 0){throw 'ARM build failed'}
& "$cc-objdump.exe" -d arm.elf | Set-Content arm.asm -Encoding ascii
& "$cc-size.exe" arm.elf
