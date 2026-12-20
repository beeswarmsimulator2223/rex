-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.ConversationRowSubtitle
-- Decompile time: 2.25 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

local function isNonEmpty(a1) -- Line: 24
    if typeof(a1) == "string" then
        return a1 ~= ""
    end

    return a1:map(function(a1) -- Line: 28; types: a1: string
        return a1 ~= ""
    end)
end

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: React (val), isNonEmpty (val), Foundation (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.subtitleText}
    local v2 = useMemo(
        function() -- Line: 34; upvalues: isNonEmpty (upval), a1 (val)
            return isNonEmpty(a1.subtitleText)
        end,
        v1
    )

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-xsmall size-full-0 auto-y padding-right-medium clip",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            subtitle = React.createElement(
                Foundation.Text,
                {
                    tag = "shrink auto-xy text-body-small text-align-x-left text-truncate-split content-default",
                    LayoutOrder = 1,
                    Text = a1.subtitleText,
                    Visible = v2,
                }
            ),
            inlineTimestamp = React.createElement(
                Foundation.View,
                {
                    tag = "row align-y-center gap-xsmall auto-xy",
                    LayoutOrder = 2,
                    testId = "conversation-row-inline-timestamp",
                    Visible = React.useMemo(
                        function() -- Line: 37; upvalues: isNonEmpty (upval), a1 (val)
                            return isNonEmpty(a1.timestampText)
                        end,
                        {a1.timestampText}
                    ),
                },
                {
                    separator = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-body-small content-default",
                            Text = "·",
                            LayoutOrder = 1,
                            Visible = v2,
                        }
                    ),
                    timestamp = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-body-small content-default",
                            LayoutOrder = 2,
                            testId = "conversation-row-timestamp",
                            Text = a1.timestampText,
                        }
                    ),
                }
            ),
        }
    )
end)