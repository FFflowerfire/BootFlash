 # hello github's friends this a temporary root to permanent root's tool

echo "此工具需要解除bootloader锁" # use the tool need unlock bootloader
echo "如果没解锁 后果自负"
echo "刷入永久Old模式(1) 刷入永久New模式(2) 刷入永久NewAB模式(3)" # Old mode New Mode and NewAB mode Old mode is flash /dev/block/by-name/boot Conversely New and NewAB mode is need /dev/block/by-name/init_boot or a_b
read opt
if [ "$opt" = "1" ]; then
echo "路径(必须是boot二进制):" # need binary of boot
read boot
dd if="$boot" of=/dev/block/by-name/boot
elif [ "$opt" = "2" ]; then
echo "路径(必须是init_boot二进制):" # need binary of init_boot
read boot
dd if="$boot" of=/dev/block/by-name/init_boot
elif [ "$opt" = "3" ]; then
echo "路径1(必须是init_boot_a二进制)"
read InitbootA
echo "路径2(必须是init_boot_b二进制)" # need binary of a and b(init_boot)
read InitbootB
dd if="$InitbootA" of=/dev/block/by-name/init_boot_a
dd if="$InitbootB" of=/dev/block/by-name/init_boot_b
fi
