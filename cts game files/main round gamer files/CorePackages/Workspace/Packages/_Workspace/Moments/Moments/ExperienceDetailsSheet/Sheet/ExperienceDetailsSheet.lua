-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Sheet.ExperienceDetailsSheet
-- Decompile time: 5.32 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local InExperienceDetailsPromptContainer = require(Parent.InExperienceDetailsPrompt.InExperienceDetailsPromptContainer)
local getExperienceDetailsSheetStore = require(script.Parent.getExperienceDetailsSheetStore)
local useHideTabBarWhileOpen = require(script.Parent.useHideTabBarWhileOpen)
local useJoinExperience = require(Moments.ExperienceDetailsSheet.Join.useJoinExperience)
local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsTabsBehindModalScrim = require(Moments.Flags.FFlagMomentsTabsBehindModalScrim)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsPlayEvent = require(Moments.Flags.FFlagMomentsPlayEvent)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent

return React.memo(function()
    -- Line: 39
    -- upvalues: getExperienceDetailsSheetStore (val), useSignalState (val), useJoinExperience (val)
    -- upvalues: FFlagMomentsTabsBehindModalScrim (val), useHideTabBarWhileOpen (val), React (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), Analytics (val)
    -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (val), FFlagMomentsNavigationEvent (val)
    -- upvalues: NavigationDestinationType (val), FFlagMomentsPlayEvent (val), InExperienceDetailsPromptContainer (val)
    local u2 = getExperienceDetailsSheetStore(false)
    local u5 = useSignalState(u2.getIsOpen)
    local u8 = useSignalState(u2.getContext)
    local u10 = useJoinExperience()

    if not FFlagMomentsTabsBehindModalScrim then
        useHideTabBarWhileOpen(u5)
    end

    local v1 = {u5, u8}
    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: u5 (val), u8 (val), fireAnalyticsEvent (upval), EventNames (upval), Analytics (upval)
            if u5 and u8 then
                if u8.feedItemId ~= nil and u8.feedItemId ~= "" then
                    fireAnalyticsEvent(
                        EventNames.ExperienceDetailsOpened,
                        {
                            feedItemId = u8.feedItemId,
                            feedSessionId = u8.tracingId or "",
                            placeId = tostring(u8.placeId),
                            universeId = tostring(u8.universeId),
                        }
                    )
                    return
                end

                local v1 = if u8.feedItemId ~= nil then "empty" else "nil"
                Analytics.reportMomentSkip(
                    "feed_action",
                    v1,
                    {action = "edp"}
                )
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {u10, u8, u2.close}
    local v2 = useCallback(
        function(a1)
            -- Line: 74
            -- upvalues: u8 (val), FFlagMomentsFixRecommendationImpressionLifecycle (upval)
            -- upvalues: FFlagMomentsNavigationEvent (upval), NavigationDestinationType (upval), u10 (val)
            -- upvalues: FFlagMomentsPlayEvent (upval), u2 (val)
            -- types: a1: number?
            if u8 then
                local v1 = nil

                if FFlagMomentsFixRecommendationImpressionLifecycle and u8.onBeforeJoin ~= nil then
                    v1 = u8.onBeforeJoin(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.ExperienceJoin)
                end

                u10(u8, a1, if not FFlagMomentsPlayEvent then nil else v1)
            end

            u2.close()
        end,
        v1
    )

    if u5 and u8 ~= nil then
        return React.createElement(
            InExperienceDetailsPromptContainer,
            {universeId = tostring(u8.universeId), onClose = u2.close, onJoin = v2}
        )
    end

    return nil
end)