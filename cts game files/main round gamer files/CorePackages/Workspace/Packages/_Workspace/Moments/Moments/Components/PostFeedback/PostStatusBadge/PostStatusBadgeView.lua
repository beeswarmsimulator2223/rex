-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusBadge.PostStatusBadgeView
-- Decompile time: 2.44 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local ColorMode = Foundation.Enums.ColorMode
local IconSize = Foundation.Enums.IconSize

local function PillIcon(a1)
    -- Line: 34
    -- upvalues: useTokens (val), React (val), Icon (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        Icon,
        {
            LayoutOrder = 1,
            testId = "moments-post-status-badge-icon",
            name = a1.name,
            size = IconSize.XSmall,
            style = (useTokens()).Color.Content.Emphasis,
        }
    )
end

return function(a1)
    -- Line: 45
    -- upvalues: React (val), View (val), FoundationProvider (val), ColorMode (val), PillIcon (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row position-top-left anchor-top-left size-full-0 auto-y padding-small",
            testId = "moments-post-status-badge",
            ZIndex = a1.ZIndex,
        },
        {
            DarkScope = React.createElement(
                FoundationProvider,
                {colorMode = ColorMode.Dark},
                {
                    Pill = React.createElement(
                        View,
                        {
                            tag = "row align-y-center shrink gap-xsmall size-0-600 auto-x padding-x-small radius-circle bg-over-media-300",
                        },
                        {
                            Icon = if a1.icon == nil then
                                nil
                            else
                                React.createElement(
                                    PillIcon,
                                    {name = a1.icon}
                                ),
                            Label = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "shrink auto-xy text-caption-medium text-no-wrap text-truncate-end content-emphasis",
                                    Text = a1.label,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end