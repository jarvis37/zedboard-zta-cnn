$cc='S:\Xilinx\2025.2\gnu\riscv\nt\bin\riscv64-unknown-elf'
$sw=Get-Content ../SW/apps/test/kernels/test_dma.m.c -Raw
$sw.Substring($sw.IndexOf('static volatile uint32_t *_M1'),$sw.IndexOf('// Test DDR<->PCORE transfers of INT8 data in scalar mode')-$sw.IndexOf('static volatile uint32_t *_M1')).Replace('ztaTaskYield();','/* single synchronous transfer */') + "`n#endif" | Set-Content vector.inc -Encoding ascii
(Get-Content ../SW/base/config.h) -replace '^#define FPU_ENABLED TRUE','#define FPU_ENABLED FALSE' | Set-Content ../SW/base/config.h -Encoding ascii
& "$cc-gcc.exe" -march=rv32im -mabi=ilp32 -ffreestanding -fno-pic -nostdlib -msmall-data-limit=0 -Os "-Wl,--no-relax,--build-id=none" -T rv.ld dma.c ../SW/apps/main/kernels/main.m.c -o dma.elf *> dma.log
if($LASTEXITCODE -ne 0){Get-Content dma.log -First 18;throw 'GCC error'}
& "$cc-objcopy.exe" -O binary dma.elf dma.bin
& "$cc-objdump.exe" -d dma.elf | Set-Content dma.asm -Encoding ascii
Get-Content dma.asm -First 12; Get-Item dma.bin | Select-Object Name,Length
