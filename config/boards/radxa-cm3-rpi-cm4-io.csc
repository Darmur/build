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

# rockchip-rk3566-fixup.scr parses the GPIO names in param_gpio_high/param_gpio_low with setexpr
function post_config_uboot_target__radxa_cm3_rpi_cm4_io_setexpr() {
	display_alert "$BOARD" "enable setexpr in U-Boot for param_gpio_high/param_gpio_low"
	# the Radxa U-Boot tree has no scripts/config; olddefconfig runs after this hook
	run_host_command_logged sed -i "'s/^# CONFIG_CMD_SETEXPR is not set$/CONFIG_CMD_SETEXPR=y/'" .config
}

function pre_install_kernel_debs__radxa_cm3_rpi_cm4_io_gpio_lists() {
	display_alert "$BOARD" "add empty param_gpio_high/param_gpio_low to armbianEnv.txt"
	run_host_command_logged echo "param_gpio_high=" ">>" "${SDCARD}"/boot/armbianEnv.txt
	run_host_command_logged echo "param_gpio_low=" ">>" "${SDCARD}"/boot/armbianEnv.txt
}
