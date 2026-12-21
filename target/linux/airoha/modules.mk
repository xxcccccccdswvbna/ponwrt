# Airoha AN7581 Ethernet/NPU drivers as loadable modules.
# The NPU must be available before the Ethernet MAC driver.
define KernelPackage/airoha-npu
  SUBMENU:=$(NETWORK_DEVICES_MENU)
  TITLE:=Airoha AN7581 Network Processor Unit
  DEPENDS:=@TARGET_airoha_an7581
  KCONFIG:=CONFIG_NET_AIROHA_NPU
  FILES:=$(LINUX_DIR)/drivers/net/ethernet/airoha/airoha_npu.ko
  AUTOLOAD:=$(call AutoLoad,18,airoha_npu,1)
endef

$(eval $(call KernelPackage,airoha-npu))

define KernelPackage/airoha-eth
  SUBMENU:=$(NETWORK_DEVICES_MENU)
  TITLE:=Airoha AN7581 Ethernet MAC and PPE
  DEPENDS:=@TARGET_airoha_an7581 +kmod-airoha-npu +kmod-phylink
  KCONFIG:=CONFIG_NET_AIROHA
  FILES:=$(LINUX_DIR)/drivers/net/ethernet/airoha/airoha-eth.ko
  AUTOLOAD:=$(call AutoLoad,19,airoha-eth,1)
endef

$(eval $(call KernelPackage,airoha-eth))
