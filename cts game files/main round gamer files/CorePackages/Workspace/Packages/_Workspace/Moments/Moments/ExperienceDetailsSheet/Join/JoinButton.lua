-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Join.JoinButton
-- Decompile time: 3.66 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Button = Foundation.Button
local useSignalState = SignalsReact.useSignalState

require(Moments.ExperienceDetailsSheet.Types)

local FeedContext = require(Moments.Components.Feed.FeedContext)
local useJoinExperience = require(script.Parent.useJoinExperience)
local useJoinCtaImpression = require(script.Parent.useJoinCtaImpression)
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsPlayEvent = require(Moments.Flags.FFlagMomentsPlayEvent)

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useJoinExperience (val), useSignalState (val), GetMomentsPreferencesStore (val)
    -- upvalues: useJoinCtaImpression (val), FFlagMomentsFixRecommendationImpressionLifecycle (val), FeedContext (val)
    -- upvalues: React (val), Button (val), Foundation (val), FFlagMomentsNavigationEvent (val)
    -- upvalues: NavigationDestinationType (val), FFlagMomentsPlayEvent (val)
    -- types: a1: table
    local u2 = useJoinExperience()
    local v1 = useSignalState(GetMomentsPreferencesStore(false).getIsTeleporting)

    useJoinCtaImpression(a1.isDisabled == true, a1.reportsImpression == true)

    local u28 = nil

    if FFlagMomentsFixRecommendationImpressionLifecycle then
        u28 = FeedContext.useFeedOptional()
    end

    local context = a1.context
    local createElement = React.createElement
    local v2 = {
        LayoutOrder = a1.LayoutOrder,
        text = a1.text,
        size = Foundation.Enums.InputSize.Medium,
        variant = Foundation.Enums.ButtonVariant.Emphasis,
    }
    local v3 = true

    if a1.isDisabled ~= true then
        v3 = v1
    end

    v2.isDisabled = v3
    v2.testId = a1.testId

    function v2.onActivated()
        -- Line: 64
        -- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (upval), u28 (ref)
        -- upvalues: FFlagMomentsNavigationEvent (upval), NavigationDestinationType (upval), u2 (val), context (val)
        -- upvalues: FFlagMomentsPlayEvent (upval)
        local v1 = nil

        if FFlagMomentsFixRecommendationImpressionLifecycle and u28 ~= nil then
            v1 = u28.flushView(if not FFlagMomentsNavigationEvent then nil else NavigationDestinationType.ExperienceJoin)
        end

        u2(context, nil, if not FFlagMomentsPlayEvent then nil else v1)
    end

    return (createElement(Button, v2))
end)