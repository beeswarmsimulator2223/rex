-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiPlayWithReward
-- Decompile time: 4.40 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local PlayWithRewardComponent_2 = require(Parent.PlayWithRewardComponent)
local GamePlayButton = require(Parent.GamePlayButton)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local PlayWithRewardComponent = PlayWithRewardComponent_2.PlayWithRewardComponent
local usePlayWithRewardData = PlayWithRewardComponent_2.usePlayWithRewardData
local usePlayButtonState = GamePlayButton.usePlayButtonState
local PlayButtonStates = GamePlayButton.PlayButtonStates
local useNavigationFocus = Navigation.useNavigationFocus
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: useNavigationFocus (val), React (val), usePlayButtonState (val), PlayButtonStates (val)
    -- upvalues: usePlayWithRewardData (val), getSduiClientPageScope (val), PlayWithRewardComponent (val)
    -- types: a1: table
    local u2 = useNavigationFocus()
    local v1, u7 = React.useState(false)
    local v2 = usePlayButtonState(a1.sduiContext and a1.sduiContext.dependencies and a1.sduiContext.dependencies.networking, a1.universeId)
    local v3 = v2.playButtonState == PlayButtonStates.Playable
    local v4 = {u2}

    React.useEffect(
        function() -- Line: 37; upvalues: u2 (val), u7 (val)
            if u2 then
                u7(true)
            end
        end,
        v4
    )

    local v5 = usePlayWithRewardData({
        universeId = a1.universeId,
        shouldFetch = v1,
        onFetchDispatched = function() -- Line: 46; upvalues: u7 (val)
            u7(false)
        end,
    })
    local playWithRewardData = v5.playWithRewardData
    local showPlayWithReward = v5.showPlayWithReward
    local v6 = v3 and showPlayWithReward and playWithRewardData
    local u63 = v2.playButtonState ~= PlayButtonStates.Loading

    if u63 then
        u63 = playWithRewardData

        if u63 then
            u63 = not v6
        end
    end

    local sduiContext = a1.sduiContext

    if sduiContext then
        sduiContext = a1.sduiContext.configKey
    end

    local v7 = {sduiContext, u63}
    React.useEffect(
        function() -- Line: 59; upvalues: sduiContext (val), u63 (val), getSduiClientPageScope (upval)
            if sduiContext and u63 then
                getSduiClientPageScope(sduiContext).set("filterPlayWithReward", true)
            end
        end,
        v7
    )

    if not v6 then
        return nil
    end

    return React.createElement(
        PlayWithRewardComponent,
        {
            universeId = a1.universeId,
            placeId = a1.placeId,
            placeIdOverride = a1.placeIdOverride,
            experienceJoinData = a1.experienceJoinData,
            flowId = playWithRewardData.flowId,
            fetchedUniverseId = playWithRewardData.universeId,
            isAdDataExpected = playWithRewardData.isAdDataExpected,
            playWithRewardAdData = playWithRewardData.adData,
            useLargerStyles = a1.useLargerStyles,
            layoutOrder = a1.layoutOrder,
        }
    )
end)