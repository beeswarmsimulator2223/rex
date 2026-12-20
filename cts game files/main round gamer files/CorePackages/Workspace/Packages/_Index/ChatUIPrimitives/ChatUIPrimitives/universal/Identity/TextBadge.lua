-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Identity.TextBadge
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return React.memo(function(a1) -- Line: 15; upvalues: Foundation (val), React (val); types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.color}
    local v3 = useMemo(
        function() -- Line: 17; upvalues: a1 (val)
            return {Transparency = 0, Color3 = a1.color}
        end,
        v2
    )
    local Emphasis = v1.LightMode.Content.Emphasis
    local Emphasis_2 = v1.DarkMode.Content.Emphasis
    local success, err = pcall(function() -- Line: 24; upvalues: a1 (val), Emphasis (val), Emphasis_2 (val)
        return a1.color:GetContrastingColor(Emphasis.Color3, Emphasis_2.Color3)
    end)

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy padding-x-xsmall padding-y-xxsmall radius-small",
            backgroundStyle = v3,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        {
            Label = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-caption-medium",
                    Text = a1.text,
                    textStyle = if not success then
                        Emphasis_2
                    else
                        if err ~= Emphasis.Color3 then Emphasis_2 else Emphasis,
                }
            ),
        }
    )
end)