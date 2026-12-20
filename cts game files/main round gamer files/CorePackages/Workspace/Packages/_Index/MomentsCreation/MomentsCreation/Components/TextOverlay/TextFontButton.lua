-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextFontButton
-- Decompile time: 2.25 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), View (val), IconButton (val), BuilderIcons (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "auto-xy radius-circle", LayoutOrder = a1.LayoutOrder},
        {
            Icon = React.createElement(
                IconButton,
                {
                    isCircular = true,
                    icon = BuilderIcons.Icon.TextUppercaseALowercaseA,
                    onActivated = a1.onToggle,
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
            Highlight = if not a1.expanded then
                nil
            else
                React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        tag = "size-full radius-circle",
                        backgroundStyle = (useTokens()).Color.State.Hover,
                    }
                ),
        }
    )
end