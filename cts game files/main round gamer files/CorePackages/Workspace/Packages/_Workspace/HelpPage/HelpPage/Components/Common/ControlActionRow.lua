-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Common.ControlActionRow
-- Decompile time: 3.38 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ActionText = require(script.Parent.ActionText)

return React.memo(function(a1)
    -- Line: 18
    -- upvalues: Foundation (val), React (val), ActionText (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId .. "Row",
        },
        {
            ActionTextContainer = React.createElement(
                Foundation.View,
                {
                    tag = "auto-y",
                    Size = UDim2.new(1, -a1.iconWidth - (Foundation.Hooks.useTokens()).Gap.Small, 0, 0),
                    LayoutOrder = if not a1.layoutOrderReversed then 1 else 2,
                    testId = a1.testId .. "Container",
                },
                {
                    ActionText = React.createElement(
                        ActionText,
                        {
                            actionLabels = a1.actionLabels,
                            textVariant = a1.textVariant,
                            textXAlignment = if not a1.layoutOrderReversed then
                                Enum.TextXAlignment.Right
                            else
                                Enum.TextXAlignment.Left,
                            testId = a1.testId,
                        }
                    ),
                }
            ),
            IconRow = a1.icon,
        }
    )
end)