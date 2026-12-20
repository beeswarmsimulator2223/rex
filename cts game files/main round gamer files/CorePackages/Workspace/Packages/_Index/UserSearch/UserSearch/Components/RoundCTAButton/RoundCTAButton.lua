-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.RoundCTAButton.RoundCTAButton
-- Decompile time: 4.36 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle

require(script.Parent.Parent.UserSearchTile.useSearchTileButtons)

return function(a1)
    -- Line: 22
    -- upvalues: useStyle (val), React (val), ImageSetButton (val), ImageSetLabel (val)
    -- types: a1: table
    local v1 = useStyle()
    local searchTileButtonProps = a1.searchTileButtonProps
    local imageColor = searchTileButtonProps.imageColor or v1.Theme.SystemPrimaryContent.Color
    local backgroundColor = searchTileButtonProps.backgroundColor
        or v1.Theme.SystemPrimaryDefault.Color
    local createElement = React.createElement
    local v2 = {Size = UDim2.fromScale(1, 1), BackgroundColor3 = backgroundColor}
    local Transparency = if not searchTileButtonProps.isDisabled then
        v1.Theme.SystemPrimaryDefault.Transparency
    else
        v1.Theme.Overlay.Transparency
    v2.BackgroundTransparency = Transparency
    v2[React.Event.Activated] = searchTileButtonProps.onActivated
    local v3 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.5, 0)}
        ),
        Layout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, v1.Tokens.Size.Size_350, 0, v1.Tokens.Size.Size_350),
        Image = searchTileButtonProps.icon,
        ImageColor3 = imageColor,
    }
    local Transparency_2 = if not searchTileButtonProps.isDisabled then
        v1.Theme.SystemPrimaryContent.Transparency
    else
        v1.Theme.Overlay.Transparency
    v4.ImageTransparency = Transparency_2
    v3.Icon = createElement_4(ImageSetLabel, v4)

    return createElement(ImageSetButton, v2, v3)
end