-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Constants
-- Decompile time: 2.84 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ColorNamespace = require(Foundation.Enums.ColorNamespace)

require(Foundation.Components.Types)

local StateLayerMode = require(Foundation.Enums.StateLayerMode)
local InputPlacement = require(Foundation.Enums.InputPlacement)
local v1 = {}
v1[InputPlacement.Start] = Enum.HorizontalAlignment.Right
v1[InputPlacement.End] = Enum.HorizontalAlignment.Left
local v2 = {}
local v3 = {}
v3[ColorNamespace.Color] = StateLayerMode.Default
v3[ColorNamespace.Inverse] = StateLayerMode.Inverse
v3[ColorNamespace.LightMode] = StateLayerMode.Light
v3[ColorNamespace.DarkMode] = StateLayerMode.Dark
v2[false] = v3
v3 = {}
v3[ColorNamespace.Color] = StateLayerMode.Inverse
v3[ColorNamespace.Inverse] = StateLayerMode.Default
v3[ColorNamespace.LightMode] = StateLayerMode.Dark
v3[ColorNamespace.DarkMode] = StateLayerMode.Light
v2[true] = v3

return {
    MAX_LAYOUT_ORDER = 2147483648,
    MIN_LAYOUT_ORDER = -2147483648,
    DISABLED_TRANSPARENCY = 0.5,
    DEFAULT_DELAY_TIME = 0.15,
    DEFAULT_INPUT_FIELD_WIDTH_PIXELS = 400,
    DEFAULT_NUMBER_INPUT_WIDTH = 300,
    TOOLTIP_MAX_WIDTH = 280,
    FLOATING_MAX_WIDTH = 480,
    CARD_SIDE_MEDIA_MAX_WIDTH_SCALE = 0.5,
    CARD_SIDE_MEDIA_DEFAULT_WIDTH = 136,
    SHADOW_IMAGE = "component_assets/dropshadow_17_8",
    SHADOW_SIZE = 16,
    PLUGIN_SHADOW_SIZE = 4,
    BUILDER_SANS_FONT_ASSET = "rbxasset://fonts/families/BuilderSans.json",
    MODAL = {
        DISABLE_SELECTION = {Selectable = false},
        TRAP_FOCUS = {
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        },
    },
    COLOR_NAMESPACE_TO_STATE_LAYER_MODE = v2,
    INPUT_PLACEMENT_TO_LABEL_ALIGNMENT = v1,
}