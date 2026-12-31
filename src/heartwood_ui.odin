package heartwood

import "lindale:sdk"

draw :: proc(plug: ^sdk.PluginController) {
	sdk.draw_set_clear_color(plug.draw, sdk.ColorF32{0.2, 0.1, 0.2, 1})
}

setup_controller :: proc(plug: ^sdk.PluginController) -> rawptr {
	return nil
}

