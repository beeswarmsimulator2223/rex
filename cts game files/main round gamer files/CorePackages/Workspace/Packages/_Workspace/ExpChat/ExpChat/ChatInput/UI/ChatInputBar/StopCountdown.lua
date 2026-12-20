-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.StopCountdown
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return React.memo(function(a1) -- Line: 17; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy radius-circle",
            Visible = a1.Visible,
            LayoutOrder = a1.LayoutOrder,
            GroupTransparency = a1.transparencyValue,
        },
        {
            Progress = React.createElement(
                Foundation.Progress,
                {
                    tag = "position-center-center anchor-center-center",
                    ZIndex = 2,
                    shape = Foundation.Enums.ProgressShape.Circle,
                    size = Foundation.Enums.ProgressSize.Medium,
                    value = a1.countdownProgress:map(function(a1) -- Line: 28; types: a1: number
                        return math.clamp(a1, 0, 1) * 100
                    end),
                }
            ),
            Icon = React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    icon = Foundation.Enums.IconName.StopSmall,
                    size = Foundation.Enums.InputSize.Small,
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    onActivated = a1.onActivated,
                }
            ),
        }
    )
end)