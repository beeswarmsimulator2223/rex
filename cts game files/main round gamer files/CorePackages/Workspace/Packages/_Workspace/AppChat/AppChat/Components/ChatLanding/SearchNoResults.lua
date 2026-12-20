-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.SearchNoResults
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 19
    -- upvalues: useLocalization (val), useTokens (val), React (val), View (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization({noChatFound = "Feature.Chat.Label.NoChatFound"})
    local v2 = useTokens()
    local v3 = UDim.new(0, v2.Padding.Large)

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center gap-small size-full",
            padding = {
                top = UDim.new(0, (a1.topPadding or 0) + v2.Padding.Large),
                bottom = v3,
                left = v3,
                right = v3,
            },
        },
        {
            SearchNoResultsMessage = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default",
                    Text = v1.noChatFound,
                }
            ),
        }
    )
end