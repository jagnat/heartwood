package heartwood

import "lindale:sdk"

draw :: proc(plug: ^sdk.PluginController) {

	ui := plug.ui

	if sdk.ui_frame_scoped(ui) {
	}
}

setup_controller :: proc(plug: ^sdk.PluginController) -> rawptr {
	return nil
}

