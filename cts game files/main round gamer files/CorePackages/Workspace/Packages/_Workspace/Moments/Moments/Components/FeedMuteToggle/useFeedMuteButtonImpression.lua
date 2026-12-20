-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.useFeedMuteButtonImpression
-- Decompile time: 2.20 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local FFlagMomentsFixOverlayRemountImpressions = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)
local MomentImpressionMemory = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)

require(script.Parent.getFeedMuteVariant)

local useIsSettledActiveMoment = require(script.Parent.useIsSettledActiveMoment)
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: useIsSettledActiveMoment (val), FFlagMomentsFixOverlayRemountImpressions (val)
    -- upvalues: MomentImpressionMemory (val), React (val), fireAnalyticsEvent (val), EventNames (val)
    -- types: a2: string, a3: string?
    local u4 = useIsSettledActiveMoment()
    local u13 = if not FFlagMomentsFixOverlayRemountImpressions then
        React.useRef(false)
    else
        if a3 == nil then React.useRef(false) else MomentImpressionMemory.useImpressionRef(a3)
    local v1 = {u4, a1, a2}

    React.useEffect(
        function()
            -- Line: 29
            -- upvalues: u13 (val), u4 (val), fireAnalyticsEvent (upval), EventNames (upval), a1 (val), a2 (val)
            local current = u13.current
            u13.current = u4

            if u4 and not current then
                fireAnalyticsEvent(
                    EventNames.FeedMuteButtonImpression,
                    {placement = a1, momentId = a2}
                )
            end
        end,
        v1
    )
end