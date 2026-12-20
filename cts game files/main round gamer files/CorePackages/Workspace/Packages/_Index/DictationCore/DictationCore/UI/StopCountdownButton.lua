-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.UI.StopCountdownButton
-- Decompile time: 0.94 ms

local Parent = script:FindFirstAncestor("DictationCore").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local CountdownRing = require(script.Parent.CountdownRing)

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: React (val), Foundation (val), CountdownRing (val)
    -- types: a1: table
    local countdownProgress = a1.countdownProgress
    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy radius-circle",
            Visible = a1.Visible,
            LayoutOrder = a1.LayoutOrder,
            GroupTransparency = a1.transparencyValue,
        },
        {
            Progress = if countdownProgress == nil then
                nil
            else
                React.createElement(
                    CountdownRing,
                    {countdownProgress = countdownProgress}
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