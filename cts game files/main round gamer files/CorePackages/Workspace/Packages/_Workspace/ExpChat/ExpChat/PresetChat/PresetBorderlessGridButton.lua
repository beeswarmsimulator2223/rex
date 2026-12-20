-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetBorderlessGridButton
-- Decompile time: 1.83 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

return React.memo(function(a1) -- Line: 20; upvalues: Foundation (val), React (val); types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local unicode = a1.unicode

    return React.createElement(
        Foundation.View,
        {tag = "size-900-900", LayoutOrder = a1.layoutOrder or 0},
        {
            Button = React.createElement(
                Foundation.View,
                {
                    tag = "position-center-center anchor-center-center size-1100-1100 radius-medium",
                    testId = "PresetBorderlessGridButton",
                    backgroundStyle = v1.Color.None,
                    onActivated = React.useCallback(
                        function() -- Line: 24; upvalues: a1 (val), unicode (val)
                            a1.onActivated(unicode)
                        end,
                        {a1.onActivated, unicode}
                    ),
                    selection = {Selectable = true},
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.Background},
                    ref = a1.buttonRef,
                },
                {
                    Emoji = React.createElement(
                        Foundation.Text,
                        {
                            tag = "position-center-center anchor-center-center size-800-800 text-heading-medium text-align-x-center text-align-y-center content-default",
                            Text = unicode,
                        }
                    ),
                }
            ),
        }
    )
end)