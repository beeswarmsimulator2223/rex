-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.PostInsightsCoachmark
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local usePostInsightsCoachmarkViewModel = require(script.Parent.usePostInsightsCoachmarkViewModel)

return function(a1)
    -- Line: 18
    -- upvalues: usePostInsightsCoachmarkViewModel (val), Parent (val), React (val), Foundation (val)
    local v1 = usePostInsightsCoachmarkViewModel(a1)

    if not v1.shouldMount then
        return a1.children
    end

    return React.createElement(
        require(Parent.MomentsCommon.PersistentCoachmark),
        {
            title = v1.title,
            text = v1.text,
            impressionCache = v1.impressionCache,
            maxImpressions = v1.maxImpressions,
            autoDismissSeconds = v1.autoDismissSeconds,
            isSessionHandled = v1.isSessionHandled,
            onSessionHandled = v1.onSessionHandled,
            onImpression = v1.onImpression,
            onDismissed = v1.onDismissed,
            hidden = v1.hidden,
            side = Foundation.Enums.PopoverSide.Left,
            align = Foundation.Enums.PopoverAlign.Center,
        },
        a1.children
    )
end