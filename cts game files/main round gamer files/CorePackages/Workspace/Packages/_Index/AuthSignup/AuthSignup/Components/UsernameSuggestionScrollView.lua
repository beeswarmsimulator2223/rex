-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.UsernameSuggestionScrollView
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local AuthAnalytics = require(Parent.AuthAnalytics)
local usernameSuggestionShown = AuthAnalytics.Events.usernameSuggestionShown
local EventStreamConstants = AuthAnalytics.EventStreamConstants

return function(a1)
    -- Line: 19
    -- upvalues: React (val), Foundation (val), usernameSuggestionShown (val), EventStreamConstants (val), View (val)
    -- upvalues: ScrollBarVisibility (val)
    -- types: a1: table
    local Pill, createElement_3, v1
    local v2 = {}

    for i, v in ipairs(a1.suggestionUsernames) do
        createElement_3 = React.createElement
        Pill = Foundation.Pill
        v1 = {
            isDisabled = false,
            text = v,
            onActivated = function() -- Line: 25; upvalues: a1 (val), v (val)
                a1.onUsernameSelected(v)
            end,
        }
        v2[i] = (createElement_3(Pill, v1))
    end

    React.useEffect(
        function() -- Line: 32; upvalues: usernameSuggestionShown (upval), a1 (val), EventStreamConstants (upval)
            usernameSuggestionShown(a1.eventContext, a1.inputUsername, a1.suggestionUsernames, EventStreamConstants.Field.Username)
        end,
        {}
    )

    return React.createElement(
        View,
        {LayoutOrder = a1.layoutOrder, tag = {["size-full-1100 padding-y-small"] = true}},
        {
            React.createElement(
                Foundation.ScrollView,
                {
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.XY,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        scrollBarVisibility = ScrollBarVisibility.None,
                    },
                    tag = {["row gap-small no-wrap size-full-1000"] = true},
                },
                v2
            ),
        }
    )
end