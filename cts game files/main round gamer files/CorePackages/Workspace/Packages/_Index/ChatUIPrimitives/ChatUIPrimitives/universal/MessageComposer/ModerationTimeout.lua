-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.ModerationTimeout
-- Decompile time: 1.86 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Countdown = require(script.Parent.Countdown)

return function(a1) -- Line: 20; upvalues: Foundation (val), React (val), Countdown (val); types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local untilTimestamp = a1.state.untilTimestamp

    if a1.state.status == "loading" then
        return React.createElement(
            Foundation.View,
            {
                tag = "row align-x-center align-y-center size-full",
                testId = "moderationTimeoutLoading",
                GroupTransparency = a1.transparency,
            },
            {
                Spinner = React.createElement(
                    Foundation.Loading,
                    {size = Foundation.Enums.IconSize.Medium}
                ),
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-small size-full padding-left-large padding-right-medium",
            testId = "moderationTimeout",
            GroupTransparency = a1.transparency,
        },
        {
            Copy = React.createElement(
                Foundation.Text,
                {
                    tag = "fill auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-system-alert",
                    LayoutOrder = 1,
                    Text = a1.state.text or "",
                }
            ),
            Trailing = React.createElement(
                Foundation.View,
                {tag = "row align-y-center gap-small auto-xy", LayoutOrder = 2},
                {
                    Countdown = if untilTimestamp == nil then
                        nil
                    else
                        React.createElement(
                            Countdown,
                            {LayoutOrder = 1, untilTimestamp = untilTimestamp}
                        ),
                    AlertIcon = React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            name = Foundation.Enums.IconName.TriangleExclamation,
                            size = Foundation.Enums.IconSize.Medium,
                            style = v1.Color.System.Alert,
                        }
                    ),
                }
            ),
        }
    )
end