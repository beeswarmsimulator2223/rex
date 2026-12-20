-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.ToastHoldButton
-- Decompile time: 1.99 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ToastNotification").Parent
local React = require(Parent.React)
local AppShortcutBar = require(Parent.AppShortcutBar)
local useTokens = (require(Parent.Foundation)).Hooks.useTokens
local IconWithHoldAnimation = AppShortcutBar.IconWithHoldAnimation

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), React (val), IconWithHoldAnimation (val), UserInputService (val)
    -- types: a1: table
    local v1 = useTokens()
    local iconSize = a1.iconSize or v1.Size.Size_350

    return React.createElement(
        "CanvasGroup",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(iconSize, iconSize),
            LayoutOrder = a1.layoutOrder,
            Visible = a1.visible,
            GroupTransparency = a1.iconTransparency,
        },
        {
            HoldIcon = React.createElement(
                IconWithHoldAnimation,
                {
                    size = UDim2.fromScale(1, 1),
                    icon = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect),
                    iconSize = iconSize,
                    progress = a1.progress,
                }
            ),
        }
    )
end