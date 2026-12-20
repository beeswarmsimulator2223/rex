-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ExperienceTile.ExperienceActionRow
-- Decompile time: 2.47 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_3 = Parent.Parent.Parent
local React = require(Parent_3.React)
local Button = require(Parent.Button.Button)
local ButtonType = require(Parent.Button.Enum.ButtonType)
local ComboButton = require(Parent.Button.ComboButton)
local Images = require(Parent.ImageSet.Images)

local function u27() -- Line: 21
end

return function(a1)
    -- Line: 52
    -- upvalues: React (val), ComboButton (val), u27 (val), Images (val), Button (val), ButtonType (val)
    -- types: a1: table
    local v1
    local isActionable = a1.isActionable
    local v2 = a1.horizontalPadding or 6
    local v3 = a1.verticalPadding or 6
    local v4 = a1.height or 48
    local text = a1.text
    local icon = a1.icon

    if a1.onOverflowPressed then
        local createElement = React.createElement
        v1 = {
            position = UDim2.new(0, v2, 1, -v3 - 36),
            size = UDim2.new(1, -2 * v2, 0, v4 - 2 * v3),
        }
        local v5 = {text = text, icon = icon}
        local onPlayPressed = a1.onPlayPressed or u27
        v5.onActivated = onPlayPressed
        v5.isDisabled = not isActionable
        v1.button = v5
        v1.overflow = {
            icon = Images["icons/actions/truncationCollapse"],
            onActivated = a1.onOverflowPressed,
            isDisabled = not isActionable,
        }

        return createElement(ComboButton, v1)
    end

    local createElement_2 = React.createElement
    v1 = {}
    local buttonType = if not a1.buttonType then ButtonType.PrimaryContextual else a1.buttonType
    v1.buttonType = buttonType
    v1.text = text
    v1.icon = icon
    v1.size = UDim2.new(1, -2 * v2, 0, v4 - 2 * v3)
    v1.position = UDim2.new(0, v2, 1, -v3 - 36)
    v1.userInteractionEnabled = isActionable
    local onPlayPressed_2 = a1.onPlayPressed or u27
    v1.onActivated = onPlayPressed_2
    v1.isDisabled = not isActionable
    v1.isLoading = a1.buttonLoading
    v1.feedbackType = a1.feedbackType
    v1.DO_NOT_USE_useUIBloxButton = a1.DO_NOT_USE_useUIBloxButton

    return createElement_2(Button, v1)
end