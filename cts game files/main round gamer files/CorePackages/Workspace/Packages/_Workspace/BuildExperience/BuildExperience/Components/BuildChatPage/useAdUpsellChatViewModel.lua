-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.useAdUpsellChatViewModel
-- Decompile time: 28.83 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.CreatorAgentChat)

local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local adCampaignScheduleUtils = require(BuildExperience.Components.Ads.adCampaignScheduleUtils)

require(BuildExperience.Chat.chatTypes)

local GetAdUpsellEventStore = require(BuildExperience.Stores.GetAdUpsellEventStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local useCreateAdCampaign = require(BuildExperience.Components.Ads.useCreateAdCampaign)
local useGetAdCampaignEligibility = require(BuildExperience.Components.Ads.useGetAdCampaignEligibility)
local useGetAdCampaigns = require(BuildExperience.Components.Ads.useGetAdCampaigns)
local adUpsellPublishUtils = require(script.Parent.adUpsellPublishUtils)
local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local FFlagBuildAdsNotificationRouting = require(Parent.SharedFlags).FFlagBuildAdsNotificationRouting
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local useAdsCampaignDeepLink = require(BuildExperience.Components.Ads.useAdsCampaignDeepLink)
local EngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage = if not EngineFeature then
    nil
else
    require(BuildExperience.Storage.BuildAppStorage)

return function(a1)
    -- Line: 82
    -- upvalues: GetAdUpsellEventStore (val), SignalsReact (val), React (val), useGetAdCampaignEligibility (val)
    -- upvalues: adCampaignEligibilityUtils (val), useCreateAdCampaign (val), FFlagEnablePaidAds (val)
    -- upvalues: useGetAdCampaigns (val), adCampaignScheduleUtils (val), FFlagBuildAdUpsell (val)
    -- upvalues: useAdsCampaignDeepLink (val), FFlagBuildAdsNotificationRouting (val), adUpsellPublishUtils (val)
    -- upvalues: EngineFeature (val), BuildAppStorage (val), FFlagBuildAdUpsellPinned (val)
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildAdsFundedNotCreatedError (val)
    -- types: a1: table
    local v1, v2
    local u3 = GetAdUpsellEventStore(false)
    local v3 = SignalsReact.useSignalState(u3.getRevision)
    local u11 = React.useRef(nil)
    local u15, u16 = useGetAdCampaignEligibility(a1.universeId, a1.eligibilityStore)
    local u20 = adCampaignEligibilityUtils.freeCreditsRemaining(u15)
    local v4 = adCampaignEligibilityUtils.isEligibleForFreePromotion(u15)
        and adCampaignEligibilityUtils.hasFreeCredit(u15)
            and adCampaignEligibilityUtils.hasUsableOffer(u15)
    local u37 = useCreateAdCampaign(a1.universeId, a1.sessionId)
    local isCreatePending = u37.isCreatePending
    local u42, u43 = React.useState(false)
    local v5, u48 = React.useState(nil)
    local v6, u53 = React.useState(false)
    local u57 = React.useRef(nil)
    local u61, u62 = React.useState(false)
    local u66 = React.useRef(nil)
    local v7 = nil

    if FFlagEnablePaidAds then
        v7 = React.useRef(nil)
    end

    local u75 = v7
    local v8, v9 = useGetAdCampaigns()
    local useMemo = React.useMemo
    local v10 = {a1.nowMs or 0, v8 or false}
    local v11 = useMemo(
        function() -- Line: 122; upvalues: a1 (val)
            if a1.nowMs ~= nil then
                return a1.nowMs
            end

            return DateTime.now().UnixTimestampMillis
        end,
        v10
    )
    local v12 = false

    if v9 == "Ready" then
        v12 = adCampaignScheduleUtils.hasActiveCampaign(v8, a1.universeId, v11)
    end

    local useCallback = React.useCallback
    local v13 = {u37.clearCreateError, u37.hasCreateError}
    local u109 = useCallback(
        function(a1)
            -- Line: 133
            -- upvalues: u53 (val), FFlagEnablePaidAds (upval), u37 (val), u48 (val), adCampaignEligibilityUtils (upval)
            -- upvalues: u43 (val)
            u53(false)

            if not FFlagEnablePaidAds then
                u37.clearCreateError()
            end

            u48(function(a1_2)
                -- Line: 140
                -- upvalues: FFlagEnablePaidAds (upval), u37 (upval), adCampaignEligibilityUtils (upval), a1 (val)
                if FFlagEnablePaidAds and u37.hasCreateError and a1_2 ~= nil then
                    return a1_2
                end

                return adCampaignEligibilityUtils.campaignSheetTerms(a1, DateTime.now().UnixTimestampMillis)
            end)

            u43(true)
        end,
        v13
    )
    local u138 = nil

    if FFlagBuildAdUpsell then
        u138 = useAdsCampaignDeepLink({
            universeId = a1.universeId,
            sessionId = a1.sessionId,
            isPageVisible = a1.isPageVisible,
            eligibilityStore = a1.eligibilityStore,
            canPresent = if not FFlagBuildAdsNotificationRouting then nil else not isCreatePending and not u61,
            onOpen = function(a1) -- Line: 167; upvalues: u42 (val), isCreatePending (val), u61 (val), u109 (val)
                if not u42 and not isCreatePending and not u61 then
                    u109(a1)
                    return true
                end

                return false
            end,
        })
    end

    local useMemo_2 = React.useMemo
    local v14 = {a1.messages}
    local u146 = useMemo_2(
        function() -- Line: 177; upvalues: adUpsellPublishUtils (upval), a1 (val)
            return adUpsellPublishUtils.getLastMessageKey(a1.messages)
        end,
        v14
    )
    local useEffect = React.useEffect
    local v15 = {
        if u138 == nil then a1.universeId or 0 else u138.scopeRevision,
        not (u138 ~= nil) and a1.sessionId or "",
    }

    useEffect(
        function()
            -- Line: 181
            -- upvalues: u43 (val), u48 (val), u53 (val), u66 (val), FFlagEnablePaidAds (upval), u75 (val), u62 (val)
            u43(false)
            u48(nil)
            u53(false)

            u66.current = nil

            if FFlagEnablePaidAds then
                u75.current = nil
            end

            u62(false)
        end,
        v15
    )

    v15 = {u61, u16, u15, u20}
    React.useEffect(
        function()
            -- Line: 202
            -- upvalues: FFlagEnablePaidAds (upval), u16 (val), u15 (val), u75 (val), u61 (val), u66 (val), u62 (val)
            -- upvalues: u20 (val)
            if not FFlagEnablePaidAds then
                if u61 and u16 == "Ready" and u15 ~= nil and u20 ~= u66.current then
                    u66.current = nil
                    u62(false)
                end

                return
            end

            local v1 = false

            if u16 == "Ready" then
                v1 = false

                if u15 ~= nil then
                    v1 = u15 ~= u75.current
                end
            end

            if u61 then
                if v1 or u16 == "Failed" then
                    u66.current = nil
                    u75.current = nil

                    u62(false)
                end
            end
        end,
        v15
    )

    local useEffect_3 = React.useEffect
    v15 = {a1.isPageVisible, isCreatePending}

    useEffect_3(
        function() -- Line: 236; upvalues: a1 (val), u53 (val), isCreatePending (val), u43 (val)
            if not a1.isPageVisible then
                u53(false)

                if not isCreatePending then
                    u43(false)
                end
            end
        end,
        v15
    )

    local u244 = React.useRef(false)
    local useEffect_4 = React.useEffect
    local v16 = {}
    local isPageVisible = a1.isPageVisible
    local hasCreateError = u37.hasCreateError
    local v17 = u138
    local v18 = a1.universeId ~= nil
    local v19 = a1.universeId or 0
    local v20 = a1.sessionId ~= nil
    v16[1] = u3
    v16[2] = isCreatePending
    v16[3] = isPageVisible
    v16[4] = hasCreateError
    v16[5] = v17
    v16[6] = v18
    v16[7] = v19
    v16[8] = v20
    v16[9] = a1.sessionId or ""

    useEffect_4(
        function()
            -- Line: 262
            -- upvalues: u244 (val), isCreatePending (val), u57 (val), u138 (ref), a1 (val), u37 (val), u3 (val)
            -- upvalues: u62 (val), FFlagEnablePaidAds (upval), u75 (val), u66 (val), u43 (val), u53 (val)
            local current = u244.current
            u244.current = isCreatePending

            if current and not isCreatePending then
                local v1
                local current_2 = u57.current
                u57.current = nil

                if u138 == nil then
                    v1 = false

                    if current_2 ~= nil then
                        v1 = false

                        if current_2.universeId == a1.universeId then
                            v1 = current_2.sessionId == a1.sessionId
                        end
                    end
                else
                    v1 = u138.finishCreate()
                end

                if not u37.hasCreateError and v1 then
                    if a1.universeId ~= nil then
                        u3.dismissPermanently(a1.universeId)
                    end

                    u62(if not FFlagEnablePaidAds then u66.current ~= nil else u75.current ~= nil)

                    if a1.isPageVisible then
                        u43(false)
                        u53(true)
                    end
                end
            end
        end,
        v16
    )

    local useMemo_3 = React.useMemo
    v16 = {}
    local v21 = a1.universeId ~= nil
    local v22 = a1.universeId or 0
    local v23 = a1.sessionId ~= nil
    v16[1] = v3
    v16[2] = v21
    v16[3] = v22
    v16[4] = v23
    v16[5] = a1.sessionId or ""
    local u343 = useMemo_3(
        function() -- Line: 306; upvalues: EngineFeature (upval), a1 (val), BuildAppStorage (upval)
            if EngineFeature and a1.universeId ~= nil then
                return (BuildAppStorage.getAdUpsellState(a1.universeId, a1.sessionId))
            end

            return nil
        end,
        v16
    )
    local dismissedPermanently = true

    if u343 ~= nil then
        dismissedPermanently = not u343.isAvailable or u343.dismissedPermanently
    end

    local isPublic = a1.isPublic
        and v4 and not dismissedPermanently and not v12 and not u61
    React.useEffect(
        function() -- Line: 329; upvalues: u343 (val), u3 (val)
            if u343 ~= nil and not u343.isAvailable then
                u3.retryStorageRead()
            end
        end,
        {u3, u343 ~= nil, not (u343 == nil) and u343.isAvailable or false}
    )

    React.useEffect(
        function()
            -- Line: 342
            -- upvalues: a1 (val), FFlagBuildAdUpsellPinned (upval), u146 (val), u343 (val), u3 (val)
            if a1.universeId ~= nil and a1.sessionId ~= nil then
                if not FFlagBuildAdUpsellPinned and u146 == nil then
                    return
                end

                if u343 ~= nil and u343.pendingMilestoneCount ~= 0 then
                    u3.attachPendingMilestones(a1.universeId, a1.sessionId, if not FFlagBuildAdUpsellPinned then u146 else nil)
                end
            end
        end,
        {
            u3,
            a1.universeId,
            a1.sessionId,
            u146,
            not (u343 == nil) and u343.pendingMilestoneCount or 0,
        }
    )

    local v24 = {}
    v21 = nil
    local useMemo_4 = React.useMemo
    v17 = {a1.messages}
    local u472 = useMemo_4(
        function() -- Line: 369; upvalues: adUpsellPublishUtils (upval), a1 (val)
            return adUpsellPublishUtils.getMessageIndexByKey(a1.messages)
        end,
        v17
    )
    local useEffect_7 = React.useEffect
    v18 = {u3, a1.isHistoryExhausted, a1.universeId, a1.sessionId, u472, v3}

    useEffect_7(
        function() -- Line: 373; upvalues: FFlagBuildAdUpsellPinned (upval), a1 (val), u11 (val), u472 (val), u3 (val)
            if FFlagBuildAdUpsellPinned then
                return
            end

            local v1 = if a1.universeId == nil or a1.sessionId == nil then
                nil
            else
                ("%*:%*"):format(a1.universeId, a1.sessionId)

            if not a1.isHistoryExhausted then
                u11.current = nil
            end

            if a1.isHistoryExhausted and v1 ~= nil and u11.current ~= v1 then
                local v2 = {}

                for i in u472 do
                    v2[i] = true
                end

                if u3.pruneAnchors(a1.universeId, a1.sessionId, v2) then
                    u11.current = v1
                end
            end
        end,
        v18
    )

    if u343 ~= nil and u343.isAvailable and isPublic then
        local afterMessageKey

        for i, j in u343.anchors do
            if not FFlagBuildAdUpsellPinned then
                afterMessageKey = j.afterMessageKey

                if afterMessageKey ~= nil then
                    v2 = u472[afterMessageKey]

                    if v2 ~= nil then
                        table.insert(
                            v24,
                            {
                                id = j.id,
                                order = j.order,
                                anchorIndex = v2,
                                isImpressed = j.impressed,
                            }
                        )
                    end
                end
            else
                table.insert(
                    v24,
                    {id = j.id, order = j.order, isImpressed = j.impressed}
                )

                v1 = u3.getTransientCongratsMessageKey(j.id)

                if v1 ~= nil then
                    v21 = u472[v1]
                end
            end
        end
    end

    local useCallback_2 = React.useCallback
    v18 = {}
    v20 = a1.universeId or 0
    v18[1] = u3
    v18[2] = v20
    v18[3] = a1.sessionId or ""
    v23 = useCallback_2(
        function(a1_2)
            -- Line: 432
            -- upvalues: a1 (val), u3 (val), sendBuildExperienceEvent (upval)
            -- types: a1_2: string
            if a1.universeId ~= nil and a1.sessionId ~= nil then
                if u3.markAnchorImpressed(a1.universeId, a1.sessionId, a1_2) then
                    sendBuildExperienceEvent(
                        "AD_UPSELL_IMPRESSION",
                        {universeId = a1.universeId, conversationId = a1.sessionId}
                    )
                end
            end
        end,
        v18
    )
    local useCallback_3 = React.useCallback
    v19 = {
        a1.isPageVisible,
        a1.universeId or 0,
        a1.sessionId or "",
        u15,
        u109,
        u37.hasCreateError,
        u138,
    }
    v17 = useCallback_3(
        function()
            -- Line: 445
            -- upvalues: a1 (val), FFlagBuildAdUpsell (upval), u37 (val), u138 (ref), sendBuildExperienceEvent (upval)
            -- upvalues: u109 (val), u15 (val)
            if not a1.isPageVisible then
                return
            end

            if FFlagBuildAdUpsell and not u37.hasCreateError then
                u138.clearPresentedRequest()
            end

            sendBuildExperienceEvent(
                "AD_UPSELL_CREATE_CLICK",
                {universeId = a1.universeId, conversationId = a1.sessionId}
            )

            u109(u15)
        end,
        v19
    )
    local useCallback_4 = React.useCallback
    v20 = {u37.clearCreateError, u37.dismissCreateError, u138}
    v18 = useCallback_4(
        function()
            -- Line: 470
            -- upvalues: u43 (val), FFlagBuildAdUpsell (upval), u138 (ref), FFlagEnablePaidAds (upval)
            -- upvalues: FFlagBuildAdsFundedNotCreatedError (upval), u37 (val)
            u43(false)

            if FFlagBuildAdUpsell then
                u138.clearPresentedRequest()
            end

            if FFlagEnablePaidAds then
                if FFlagBuildAdsFundedNotCreatedError then
                    u37.dismissCreateError()
                    return
                end

                u37.clearCreateError()
            end
        end,
        v20
    )
    local useCallback_5 = React.useCallback
    v1 = {
        a1.universeId or 0,
        a1.sessionId or "",
        u20,
        u15,
        u37.createCampaign,
        u138,
    }
    v19 = useCallback_5(
        function(a1_2)
            -- Line: 491
            -- upvalues: FFlagBuildAdUpsell (upval), u138 (ref), a1 (val), sendBuildExperienceEvent (upval), u57 (val)
            -- upvalues: u66 (val), u20 (val), FFlagEnablePaidAds (upval), u75 (val), u15 (val), u37 (val)
            local v1 = if not FFlagBuildAdUpsell then nil else u138.getPresentedRequestId()
            local v2 = {universeId = a1.universeId, conversationId = a1.sessionId}

            if v1 == nil then
                sendBuildExperienceEvent("AD_UPSELL_CREATE_CONFIRM_CLICK", v2)
            else
                sendBuildExperienceEvent(
                    "AD_CAMPAIGN_DEEP_LINK_CONFIRM_CLICK",
                    v2,
                    {requestId = v1}
                )
            end

            if u138 == nil then
                u57.current = {universeId = a1.universeId, sessionId = a1.sessionId}
            else
                u138.startCreate()
            end

            u66.current = u20

            if FFlagEnablePaidAds then
                u75.current = u15
            end

            u37.createCampaign(if not FFlagEnablePaidAds then nil else a1_2)
        end,
        v1
    )
    v20 = React.useCallback(
        function() -- Line: 527; upvalues: u53 (val)
            u53(false)
        end,
        {}
    )
    local useCallback_7 = React.useCallback
    local v25 = {}
    local v26 = a1.universeId or 0
    v25[1] = u3
    v25[2] = v26
    v25[3] = a1.sessionId or ""
    v1 = useCallback_7(
        function() -- Line: 531; upvalues: a1 (val), u3 (val), sendBuildExperienceEvent (upval)
            if a1.universeId == nil then
                return
            end

            u3.dismissPermanently(a1.universeId)

            sendBuildExperienceEvent(
                "AD_UPSELL_DISMISS_CLICK",
                {universeId = a1.universeId, conversationId = a1.sessionId}
            )
        end,
        v25
    )
    v2 = if v5 == nil then
        nil
    else
        if v5.durationDays == nil then
            nil
        else
            adCampaignScheduleUtils.campaignEndMs(v5.runStartMs, v5.durationDays)

    return {
        adUpsellCards = v24,
        adUpsellCongratsAnchorIndex = v21,
        adUpsellFreePromotionsRemaining = u20,
        isAdUpsellCreatePending = isCreatePending,
        isAdCampaignSheetOpen = u42,
        hasAdCampaignCreateError = u37.hasCreateError,
        adCampaignCreateErrorKind = u37.createErrorKind,
        adCampaignAttemptedOption = if not FFlagBuildAdsFundedNotCreatedError then nil else u37.attemptedOption,
        adCampaignDurationDays = if v5 == nil then nil else v5.durationDays,
        adCampaignEstimatedPriceRobux = if v5 == nil then nil else v5.estimatedPriceRobux,
        adCampaignOffers = if v5 == nil then nil else v5.campaignOffers,
        adCampaignRunStartTimeMs = if v5 == nil then nil else v5.runStartMs,
        adCampaignRunEndTimeMs = v2,
        isAdCampaignCreatedToastVisible = v6,
        onAdCampaignCreatedToastDismiss = v20,
        onAdUpsellCreate = v17,
        onAdUpsellDismiss = v1,
        onAdUpsellImpression = v23,
        onAdCampaignSheetClose = v18,
        onAdCampaignSheetCreate = v19,
    }
end