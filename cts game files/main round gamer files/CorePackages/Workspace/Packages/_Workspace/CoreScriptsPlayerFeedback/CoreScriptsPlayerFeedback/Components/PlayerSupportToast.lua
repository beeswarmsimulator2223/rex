-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerSupportToast
-- Decompile time: 2.16 ms

local Parent = script:FindFirstAncestor("CoreScriptsPlayerFeedback").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local BuilderIcons = require(Parent.BuilderIcons)

return (React.memo(function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), BuilderIcons (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local useEffect = React.useEffect
    local v2 = {a1.onDismiss}

    useEffect(
        function() -- Line: 32; upvalues: a1 (val)
            local u0 = false
            task.delay(
                4,
                function() -- Line: 34; upvalues: u0 (ref), a1 (upval)
                    if not u0 then
                        a1.onDismiss()
                    end
                end
            )

            return function() -- Line: 39; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium auto-xy bg-system-contrast",
            Position = UDim2.new(0.5, 0, 1, -v1.Padding.XLarge * 4),
            AnchorPoint = Vector2.new(0.5, 1),
            padding = {
                left = UDim.new(0, v1.Padding.Large),
                right = UDim.new(0, v1.Padding.Large),
                top = UDim.new(0, v1.Padding.Medium),
                bottom = UDim.new(0, v1.Padding.Medium),
            },
            cornerRadius = UDim.new(0, v1.Radius.Large),
        },
        {
            CheckIcon = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = BuilderIcons.Icon.CircleCheck,
                    size = IconSize.Medium,
                    style = v1.Inverse.Content.Emphasis,
                }
            ),
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-title-medium text-align-x-left",
                    LayoutOrder = 2,
                    Text = a1.text,
                    textStyle = v1.Inverse.Content.Emphasis,
                }
            ),
        }
    )
end))