package heartwood 

import "lindale:sdk"

@(export)
get_plugin_api :: proc() -> sdk.PluginApi {
	return sdk.FRAMEWORK_API
}

@(init)
_register :: proc "contextless" () {
	sdk.register_plugin(heartwood_api)
}

Param :: enum { TestParam }

@(rodata) param_table := [Param]sdk.ParamDescriptor {
	.TestParam = {
		id = "test_param",
		name = "Test Param", short_name = "tp", min = 0, max = 100, default_value = 0,
		unit = .Percentage, flags = {.Automatable},
	},
}

get_plugin_descriptor :: proc() -> sdk.PluginDescriptor {
	return {
		.Instrument, // Plugin type
		sdk.param_table(&param_table), // params
		2, // Max channels
		sdk.ViewConfig {
			min_width = 640, min_height = 480,
			resizable = true,
		}
	}
}


heartwood_api :: sdk.PluginApi {
	get_plugin_descriptor = get_plugin_descriptor,
	process_audio = process_audio,
	draw = draw,

	setup_controller = setup_controller,
	view_attached = nil,
	view_removed = nil,
	view_resized = nil,

	setup_processor = setup_processor,
	get_latency_samples = nil,
	get_tail_samples = nil,
	reset = nil,
}

