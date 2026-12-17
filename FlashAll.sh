#!/system/bin/sh

echo "FlashAll"
echo "1.FlashAll of File 2.exit"
read output
if [ "$output" = "1" ]; then
i=0
f=0
while true;do
   i=((i+1))
   read path
   dd if="$path" of=./save"$i"
   f=((f+1))
   dd if=./save"$f" of=./boot.img
done
echo "ok"
fi

# the Flash tool not need unlock bootloader because this tool is Flash to boot.img but Flash to You device need unlock bootloader
# device block not can fix.But You Flash in device

# File README:Hello github's friends