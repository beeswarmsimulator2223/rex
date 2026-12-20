-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.TooltipV2.Constants
-- Decompile time: 1.98 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent

require(Parent_3.Types)

local TooltipOrientation = require(Parent.Tooltip.Enum.TooltipOrientation)
local Images = require(Parent_2.ImageSet.Images)
local v1 = UDim2.fromOffset(16, 8)
local v2 = v1.Y.Offset - 1
local v3 = {
    IMAGE = Images["component_assets/dropshadow_17_4"],
    SLICE_CENTER = Rect.new(12, 12, 13, 13),
    OFFSET = {
        [TooltipOrientation.Top] = 2,
        [TooltipOrientation.Bottom] = 6,
        [TooltipOrientation.Right] = 4,
        [TooltipOrientation.Left] = 4,
    },
}
local v4 = {
    IMAGE = Images["component_assets/dropshadow_17_16"],
    SLICE_CENTER = Rect.new(36, 36, 37, 37),
    OFFSET = {
        [TooltipOrientation.Top] = 28,
        [TooltipOrientation.Bottom] = 28,
        [TooltipOrientation.Right] = 28,
        [TooltipOrientation.Left] = 28,
    },
}
local v5 = {
    DEFAULT_PADDING = 12,
    DEFAULT_LIST_PADDING = 8,
    CARET_DISTANCE = 4,
    MAX_WIDTH = 240,
    HOTKEY_PADDING = 6,
    CLOSE_BUTTON_SIZE = 24,
    CLOSE_BUTTON_PADDING = 4,
    SCREEN_MARGIN = 12,
    DEFAULT_DELAY_TIME = 0.4,
    CORNER_RADIUS = UDim.new(0, 8),
    CONTENT_TO_CARET_TIP = v2,
    CONTENT_TO_CARET_CENTER = v2 - v1.Y.Offset / 2,
    CARET_IMAGE = Images["component_assets/triangleDown_16"],
    CARET_ROTATION = {
        [TooltipOrientation.Top] = 0,
        [TooltipOrientation.Bottom] = 180,
        [TooltipOrientation.Right] = 90,
        [TooltipOrientation.Left] = 270,
    },
    CARET_SIZE = v1,
    DropShadow = {Small = v3, Large = v4},
}
local v6 = {}
v6[TooltipOrientation.Top] = (Vector2.new(0, -1))
v6[TooltipOrientation.Bottom] = (Vector2.new(0, 1))
v6[TooltipOrientation.Left] = (Vector2.new(-1, 0))
v6[TooltipOrientation.Right] = (Vector2.new(1, 0))
v5.ORIENTATION_VECTOR = v6
v6 = {}
v6[TooltipOrientation.Top] = TooltipOrientation.Bottom
v6[TooltipOrientation.Bottom] = TooltipOrientation.Top
v6[TooltipOrientation.Right] = TooltipOrientation.Left
v6[TooltipOrientation.Left] = TooltipOrientation.Right
v5.OPPOSITE_ORIENTATION = v6
v5.DISTANCE_TO_CONTENT = 4 + v2
v5.MIN_DISTANCE_TO_CARET_MIDDLE = 12 + v1.X.Offset / 2
v5.INACTIVE_ANIMATION_TARGETS = {distanceOffset = -4, transparency = 1}
v5.ACTIVE_ANIMATION_TARGETS = {distanceOffset = 0, transparency = 0}
v5.ANIMATION_OPTIONS = {frequency = 5}

return table.freeze(v5)