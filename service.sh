#!/system/bin/sh

# Only this ColorOS build was checked.
[ "$(getprop ro.product.device)" = "R7" ] || exit 0
[ "$(getprop ro.build.display.id)" = "R7_11_C.01_160623" ] || exit 0

exec resetprop -n persist.sys.adb.engineermode 0
