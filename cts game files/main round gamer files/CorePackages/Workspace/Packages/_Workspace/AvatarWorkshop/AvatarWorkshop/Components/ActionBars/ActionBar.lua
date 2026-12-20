-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ActionBars.ActionBar
-- Decompile time: 3.73 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), React (val), Foundation (val), FFlagAXAvatarWorkshopPinning (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = #a1.actions
    local v3 = if not (v2 > 0) then 0 else v1.Gap.Small * (v2 - 1) / v2
    local v4 = {}

    for i, j in a1.actions do
        v4[j.key] = (React.createElement(
            Foundation.View,
            {
                tag = "row auto-y",
                Size = UDim2.new(1 / v2, -v3, 0, 0),
                LayoutOrder = i,
            },
            {
                Button = React.createElement(
                    Foundation.Button,
                    {
                        text = j.text,
                        onActivated = j.onActivated,
                        variant = j.variant,
                        size = Foundation.Enums.ButtonSize.Medium,
                        fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        testId = j.testId,
                    }
                ),
            }
        ))
    end

    if FFlagAXAvatarWorkshopPinning and a1.trailing ~= nil then
        return React.createElement(
            Foundation.View,
            {tag = "row gap-small size-full-0 auto-y"},
            {
                Actions = React.createElement(
                    Foundation.View,
                    {tag = "row fill gap-small auto-y", LayoutOrder = 1},
                    v4
                ),
                Trailing = React.createElement(
                    Foundation.View,
                    {tag = "auto-xy", LayoutOrder = 2},
                    a1.trailing
                ),
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {tag = "row gap-small size-full-0 auto-y"},
        v4
    )
end