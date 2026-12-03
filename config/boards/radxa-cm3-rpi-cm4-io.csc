# Rockchip RK3566 quad core 2-8GB RAM SoC GBe eMMC WIFI/BT on Raspberry Pi CM4 IO Board
BOARD_NAME="CM3 on RPi CM4 IO"
BOARD_VENDOR="radxa"
BOARDFAMILY="rk35xx"
BOARD_MAINTAINER=""
INTRODUCED="2022"
BOOTCONFIG="radxa-cm3-rpi-cm4-io-rk3566_defconfig"
KERNEL_TARGET="current,edge"
KERNEL_TEST_TARGET="current"
FULL_DESKTOP="yes"
BOOT_LOGO="desktop"
BOOT_FDT_FILE="rockchip/rk3566-radxa-cm3-rpi-cm4-io.dtb"
DEFAULT_OVERLAYS="radxa-cm3-i2s1-m1-gpio3c6-d2-pcm5102a radxa-cm3-spdif-m2-gpio4c4-j1-pin70 radxa-cm3-hdmi-audio-disable radxa-cm3-uart3-m0-gpio1a1-a0-j1-pin44-46"
IMAGE_PARTITION_TABLE="gpt"
BOOT_SCENARIO="spl-blobs"
BOOTFS_TYPE="fat"

# classic interface names: eth0 instead of end0
function pre_install_kernel_debs__radxa_cm3_rpi_cm4_io_ifnames() {
	display_alert "$BOARD" "add net.ifnames=0 to extraargs in armbianEnv.txt"
	run_host_command_logged sed -i "'s/^extraargs=.*/& net.ifnames=0/'" "${SDCARD}"/boot/armbianEnv.txt
}
