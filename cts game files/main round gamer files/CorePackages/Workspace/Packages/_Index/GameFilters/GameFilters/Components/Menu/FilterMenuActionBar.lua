-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.FilterMenuActionBar
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), useLocalization (val), React (val), Button (val), ButtonType (val)
    -- types: a1: table
    local v1 = useTokens()
    local Surface_100 = v1.Color.Surface.Surface_100

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = a1.LayoutOrder,
            BackgroundTransparency = Surface_100.Transparency,
            BackgroundColor3 = Surface_100.Color3,
            Size = a1.Size,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v1.Padding.XXLarge),
                    PaddingBottom = UDim.new(0, v1.Padding.XXLarge),
                    PaddingLeft = UDim.new(0, v1.Padding.XXLarge),
                    PaddingRight = UDim.new(0, v1.Padding.XXLarge),
                }
            ),
            ApplyButton = React.createElement(
                Button,
                {
                    buttonType = ButtonType.PrimaryContextual,
                    size = UDim2.fromScale(1, 1),
                    text = (useLocalization({apply = "CommonUI.Messages.Action.Apply"})).apply,
                    isDisabled = not a1.applyEnabled,
                    onActivated = a1.onApply,
                }
            ),
        }
    )
end