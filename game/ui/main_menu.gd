extends Control

var _settings_panel: PanelContainer
var _settings_button: Button

func _ready() -> void:
	_build_ui()

func _build_ui() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var background := ColorRect.new()
	background.color = Color("#20242b")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var column := VBoxContainer.new()
	column.custom_minimum_size = Vector2(420, 0)
	column.add_theme_constant_override("separation", 18)
	center.add_child(column)

	var title := Label.new()
	title.text = "NEON RUSH: CYBER CITY"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	column.add_child(title)

	var version := Label.new()
	version.text = "Version " + GameConfig.VERSION
	version.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(version)

	_settings_button = Button.new()
	_settings_button.text = "Settings"
	_settings_button.pressed.connect(_show_settings)
	column.add_child(_settings_button)

	var quit_button := Button.new()
	quit_button.text = "Quit"
	quit_button.pressed.connect(func() -> void: get_tree().quit())
	column.add_child(quit_button)

	_build_settings_panel()

func _build_settings_panel() -> void:
	_settings_panel = PanelContainer.new()
	_settings_panel.visible = false
	_settings_panel.position = Vector2(0, 0)
	_settings_panel.custom_minimum_size = Vector2(440, 0)
	add_child(_settings_panel)
	var panel_center := CenterContainer.new()
	panel_center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_settings_panel.add_child(panel_center)
	var content := VBoxContainer.new()
	content.custom_minimum_size = Vector2(380, 0)
	content.add_theme_constant_override("separation", 10)
	panel_center.add_child(content)
	var heading := Label.new()
	heading.text = "Settings"
	heading.add_theme_font_size_override("font_size", 24)
	content.add_child(heading)

	_add_slider(content, "Master volume", "master_volume")
	_add_slider(content, "Music volume", "music_volume")
	_add_slider(content, "SFX volume", "sfx_volume")
	_add_check(content, "Vibration", "vibration_enabled")
	_add_check(content, "Reduced motion", "reduced_motion")
	_add_option(content, "Graphics preset", "graphics_preset", ["low", "medium", "high"])
	_add_option(content, "Control layout", "control_layout", ["left", "right"])
	var close_button := Button.new()
	close_button.text = "Back"
	close_button.pressed.connect(func() -> void: _settings_panel.visible = false)
	content.add_child(close_button)

func _add_slider(parent: VBoxContainer, label_text: String, key: String) -> void:
	var label := Label.new()
	label.text = label_text
	parent.add_child(label)
	var slider := HSlider.new()
	slider.min_value = 0.0
	slider.max_value = 100.0
	slider.step = 1.0
	slider.value = float(SettingsService.get_setting(key, 1.0)) * 100.0
	slider.value_changed.connect(func(value: float) -> void: SettingsService.set_setting(key, value / 100.0))
	parent.add_child(slider)

func _add_check(parent: VBoxContainer, label_text: String, key: String) -> void:
	var check := CheckBox.new()
	check.text = label_text
	check.button_pressed = bool(SettingsService.get_setting(key, false))
	check.toggled.connect(func(value: bool) -> void: SettingsService.set_setting(key, value))
	parent.add_child(check)

func _add_option(parent: VBoxContainer, label_text: String, key: String, options: Array[String]) -> void:
	var label := Label.new()
	label.text = label_text
	parent.add_child(label)
	var selector := OptionButton.new()
	for option in options:
		selector.add_item(option.capitalize())
	var current := str(SettingsService.get_setting(key, options[0]))
	selector.select(maxi(0, options.find(current)))
	selector.item_selected.connect(func(index: int) -> void: SettingsService.set_setting(key, options[index]))
	parent.add_child(selector)

func _show_settings() -> void:
	_settings_panel.visible = true
	_settings_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_GO_BACK_REQUEST:
		if is_instance_valid(SaveService):
			SaveService.save_current()
