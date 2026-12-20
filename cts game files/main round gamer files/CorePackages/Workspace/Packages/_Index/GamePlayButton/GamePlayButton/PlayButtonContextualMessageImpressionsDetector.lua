-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonContextualMessageImpressionsDetector
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local Impressions = require(Parent.Impressions)
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local useImpressionsTagger = Impressions.useImpressionsTagger

require(Parent.AppCommonLib)

local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
require(Parent.PlayabilityRodux)

local sendPlayButtonContextualMessageImpressionEvent = DiscoveryAnalytics.Events.sendPlayButtonContextualMessageImpressionEvent

return function(a1)
    -- Line: 23
    -- upvalues: useImpressionsTagger (val), React (val), sendPlayButtonContextualMessageImpressionEvent (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    local playabilityStatus = a1.playabilityStatus

    if playabilityStatus then
        playabilityStatus = a1.playabilityStatus.playabilityStatus
    end

    local v1 = ("PLAY_BUTTON_CONTEXTUAL_MESSAGE_%*_%*"):format(a1.universeId, playabilityStatus)
    useImpressionsTagger(a1.containerRef, v1, 1)

    local useCallback = React.useCallback
    local v2 = {a1.universeId, a1.pageContext, playabilityStatus, a1.contextualMessage}
    local v3 = useCallback(
        function(a1_2)
            -- Line: 30
            -- upvalues: sendPlayButtonContextualMessageImpressionEvent (upval), a1 (val), playabilityStatus (val)
            -- types: a1_2: table
            if #a1_2 == 0 then
                return
            end

            sendPlayButtonContextualMessageImpressionEvent(
                {
                    universeId = a1.universeId,
                    playabilityStatus = playabilityStatus,
                    contextualMessage = a1.contextualMessage,
                },
                a1.pageContext
            )
        end,
        v2
    )

    if a1.contextualMessage and a1.contextualMessage ~= "" then
        return React.createElement(
            ScreenSizeImpressionsTracker,
            {
                ignoreBottomInset = true,
                pageContext = a1.pageContext,
                impressionsTag = v1,
                scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                sendImpressions = v3,
            }
        )
    end

    return nil
end