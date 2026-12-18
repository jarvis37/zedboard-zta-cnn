$ErrorActionPreference="Stop"
$env:Path='S:\Xilinx\2025.2\tps\mingw\10.0.0\win64.o\nt\bin;'+$env:Path
foreach($nm in 'main/kernels/main','test/kernels/test_dma','nn/kernels/conv','nn/kernels/fcn','nn/kernels/objdet'){
 $k="apps/$nm"
 & gcc.exe -E -x c "$k.p" -o "$k.x.p"
 if($LASTEXITCODE -ne 0){throw "preprocess $k"}
 & .\compiler\ztac.exe "$k.m" "$k.x.p"
 if($LASTEXITCODE -ne 0 -or !(Test-Path "$k.m.c")){throw "kernel $k"}
 Get-Item "$k.m.c" | Select-Object Name,Length
}
