-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.useFeedMuteToggleViewModel
-- Decompile time: 1.77 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.getFeedMuteVariant)

local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

return function(a1, a2)
    -- Line: 19
    -- upvalues: GetMomentsPreferencesStore (val), SignalsReact (val), React (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val)
    -- types: a2: string
    local u4 = GetMomentsPreferencesStore(false)
    local u8 = SignalsReact.useSignalState(u4.getFeedGlobalMute)
    local v1 = {u8, a1, a2, u4}

    return {
        isMuted = u8,
        onActivated = React.useCallback(
            function()
                -- Line: 26
                -- upvalues: fireAnalyticsEvent (upval), u8 (val), EventNames (upval), a1 (val), a2 (val), u4 (val)
                fireAnalyticsEvent(
                    if not u8 then EventNames.FeedMuteButtonPressed else EventNames.FeedUnmuteButtonPressed,
                    {placement = a1, momentId = a2}
                )

                u4.toggleFeedGlobalMute()
            end,
            v1
        ),
    }
end