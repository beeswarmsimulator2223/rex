-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useAdsCampaignDeepLink
-- Decompile time: 3.21 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local FFlagBuildAdsNotificationRouting = require(Parent.SharedFlags).FFlagBuildAdsNotificationRouting
local SignalsReact = require(Parent.SignalsReact)
local GetAdsCampaignDeepLinkStore = require(BuildExperience.Stores.GetAdsCampaignDeepLinkStore)
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1)
    -- Line: 32
    -- upvalues: GetAdsCampaignDeepLinkStore (val), AdCampaignEligibility (val), sendBuildExperienceEvent (val)
    -- upvalues: React (val), SignalsReact (val), FFlagBuildAdsNotificationRouting (val)
    -- types: a1: table
    local requestStore = a1.requestStore

    if not requestStore then
        requestStore = GetAdsCampaignDeepLinkStore(false)
    end

    local eligibilityStore = a1.eligibilityStore

    if not eligibilityStore then
        eligibilityStore = AdCampaignEligibility.getAdCampaignEligibilityStore(false)
    end

    local sendEvent = a1.sendEvent

    if not sendEvent then
        sendEvent = sendBuildExperienceEvent
    end

    local v1 = {requestStore}
    local u22 = React.useMemo(
        function() -- Line: 36; upvalues: requestStore (val)
            return requestStore.createChat()
        end,
        v1
    )
    local u26 = SignalsReact.useSignalState(u22.getScopeRevision)
    local u31 = React.useRef(a1.onOpen)
    u31.current = a1.onOpen
    local useEffect = React.useEffect
    local v2 = {u22, a1.universeId, a1.sessionId, a1.isPageVisible, a1.canPresent}

    useEffect(
        function() -- Line: 43; upvalues: FFlagBuildAdsNotificationRouting (upval), u22 (val), a1 (val)
            if FFlagBuildAdsNotificationRouting then
                u22.updateScope(a1.universeId, a1.sessionId, a1.isPageVisible, a1.canPresent)
                return
            end

            u22.updateScope(a1.universeId, a1.sessionId, a1.isPageVisible)
        end,
        v2
    )

    v2 = {u22, eligibilityStore, sendEvent}
    React.useEffect(
        function() -- Line: 51; upvalues: u22 (val), eligibilityStore (val), sendEvent (val), u31 (val)
            return u22.connect(
                eligibilityStore,
                sendEvent,
                function(a1) -- Line: 52; upvalues: u31 (upval)
                    return u31.current(a1)
                end
            )
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 57; upvalues: u26 (val), u22 (val)
            return {
                scopeRevision = u26,
                clearPresentedRequest = u22.clearPresentedRequest,
                getPresentedRequestId = u22.getPresentedRequestId,
                startCreate = u22.startCreate,
                finishCreate = u22.finishCreate,
            }
        end,
        {u22, u26}
    )
end