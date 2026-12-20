-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useAgentAdCampaignTurnCards
-- Decompile time: 12.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local adUpsellVisibilityUtils = require(BuildExperience.Components.Ads.AdUpsellMilestone.adUpsellVisibilityUtils)
local GetAgentAdCampaignStore = require(BuildExperience.Stores.GetAgentAdCampaignStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildAgentAdCampaignToolCallStatusFallback = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignToolCallStatusFallback)
local useAgentAdCampaignToolCallStatusFallback = require(script.Parent.useAgentAdCampaignToolCallStatusFallback)
local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)

return function(a1, a2)
    -- Line: 32
    -- upvalues: React (val), FFlagBuildAgentAdCampaignRefreshEligibility (val)
    -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (val), useAgentAdCampaignToolCallStatusFallback (val)
    -- upvalues: adCampaignEligibilityUtils (val), sendBuildExperienceEvent (val), GetAgentAdCampaignStore (val)
    -- upvalues: adUpsellVisibilityUtils (val)
    -- types: a1: table, a2: number?
    local u5 = React.useRef({})
    local useMemo = React.useMemo
    local v1 = {a1.segments, a1.getCardState}
    local v2 = useMemo(
        function() -- Line: 34; upvalues: a1 (val), FFlagBuildAgentAdCampaignRefreshEligibility (upval)
            local v1, v2
            local v3 = {}
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in a1.segments, v5, v6 do
                if j.kind == "agent_ad_campaign_card" then
                    v1 = if a1.getCardState == nil then nil else a1.getCardState(j.toolCallId)

                    if v1 ~= nil then
                        v3[j.toolCallId] = v1
                    end

                    if not FFlagBuildAgentAdCampaignRefreshEligibility then
                        v2 = v1 == nil
                    else
                        v2 = true

                        if v1 ~= nil then
                            v2 = v1.campaignId == nil
                        end
                    end

                    if v2 and j.shouldCheckCampaignStatus then
                        table.insert(v4, j.toolCallId)
                    end
                end
            end

            return {states = v3, missing = v4}
        end,
        v1
    )
    local states = v2.states
    local missing = v2.missing
    local u24 = nil

    if FFlagBuildAgentAdCampaignToolCallStatusFallback then
        table.sort(missing)

        u24 = useAgentAdCampaignToolCallStatusFallback(missing, a2)
    end

    local useMemo_2 = React.useMemo
    local v3 = {
        a1.segments,
        a1.onOfferSelected,
        a1.isPageVisible,
        a1.isCreateDisabled,
        a1.universeId,
        a1.sessionId,
        states,
        u24,
    }
    local u41 = useMemo_2(
        function()
            -- Line: 61
            -- upvalues: a1 (val), states (val), u24 (ref), FFlagBuildAgentAdCampaignRefreshEligibility (upval)
            -- upvalues: adCampaignEligibilityUtils (upval), u5 (val), React (upval), sendBuildExperienceEvent (upval)
            local current, v1, v2, v3
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in a1.segments, v5, v6 do
                if j.kind == "agent_ad_campaign_card" then
                    local toolCallId = j.toolCallId
                    local u30 = states[toolCallId]

                    if not u30 then
                        u30 = if u24 == nil then nil else u24.cardStates[toolCallId]
                    end

                    if FFlagBuildAgentAdCampaignRefreshEligibility
                        and u30 ~= nil
                        and u30.campaignId == nil
                        and u24 ~= nil then
                        u30 = u24.cardStates[toolCallId] or u30
                    end

                    v2 = false

                    if u24 ~= nil then
                        v2 = u24.pendingToolCallIds[toolCallId] == true
                    end

                    v3 = if j.offers == nil then
                        nil
                    else
                        adCampaignEligibilityUtils.getDefaultOffer(j.offers)

                    if v3 == nil then
                        fundingType = "paid"
                    else
                        local fundingType = v3.fundingType
                    end

                    local u70 = true

                    if a1.onOfferSelected ~= nil then
                        u70 = true

                        if a1.isPageVisible ~= false then
                            u70 = v2

                            if not u70 then
                                u70 = false

                                if a1.isCreateDisabled ~= nil then
                                    u70 = a1.isCreateDisabled(toolCallId)
                                end
                            end
                        end
                    end

                    current = u5.current
                    v1 = u5.current[toolCallId] or React.createRef()
                    current[toolCallId] = v1
                    v4[toolCallId] = {
                        state = u30,
                        isPending = v2,
                        fundingType = fundingType,
                        isCreateDisabled = u70,
                        cardRef = u5.current[toolCallId],
                        onCreate = function()
                            -- Line: 91
                            -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval), u30 (ref), u70 (val)
                            -- upvalues: j (val), a1 (upval), sendBuildExperienceEvent (upval), toolCallId (val)
                            -- upvalues: fundingType (val)
                            local v1

                            if not FFlagBuildAgentAdCampaignRefreshEligibility then
                                v1 = u30 ~= nil
                            else
                                v1 = false

                                if u30 ~= nil then
                                    v1 = u30.campaignId ~= nil
                                end
                            end

                            if not u70
                                and not v1
                                and j.offers ~= nil
                                and a1.onOfferSelected ~= nil then
                                sendBuildExperienceEvent(
                                    "AD_UPSELL_CREATE_CLICK",
                                    {
                                        universeId = a1.universeId,
                                        conversationId = a1.sessionId,
                                    },
                                    {
                                        context = "agent_card",
                                        toolCallId = toolCallId,
                                        fundingType = fundingType,
                                    }
                                )

                                a1.onOfferSelected(toolCallId, j.offers)
                            end
                        end,
                    }
                end
            end

            return v4
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {
        a1.scrollingFrameRef,
        a1.isPageVisible,
        a1.sessionId,
        a1.universeId,
        a1.segments,
        u41,
    }

    useEffect(
        function()
            -- Line: 126
            -- upvalues: a1 (val), GetAgentAdCampaignStore (upval), u41 (val), adUpsellVisibilityUtils (upval)
            -- upvalues: sendBuildExperienceEvent (upval)
            local current = if a1.scrollingFrameRef == nil then
                nil
            else
                a1.scrollingFrameRef.current

            if a1.isPageVisible == true and a1.sessionId ~= nil and current ~= nil then
                local reportIfVisible
                local u87 = {}
                local u88 = GetAgentAdCampaignStore(false)
                local v1 = nil
                local v2 = nil

                for i, j in a1.segments, v1, v2 do
                    if j.kind == "agent_ad_campaign_card" and j.offers ~= nil then
                        local u32 = u41[j.toolCallId]
                        local current_2 = u32.cardRef.current

                        if u32.state == nil and not u32.isPending and current_2 ~= nil then
                            function reportIfVisible()
                                -- Line: 142
                                -- upvalues: current_2 (val), current (val), adUpsellVisibilityUtils (upval), u88 (val)
                                -- upvalues: a1 (upval), j (val), sendBuildExperienceEvent (upval), u32 (val)
                                if current_2:IsDescendantOf(current)
                                    and adUpsellVisibilityUtils.isCardVisibleInScrollViewport(current, current_2)
                                    and u88.markImpressed(a1.sessionId, j.toolCallId) then
                                    sendBuildExperienceEvent(
                                        "AD_UPSELL_IMPRESSION",
                                        {
                                            universeId = a1.universeId,
                                            conversationId = a1.sessionId,
                                        },
                                        {
                                            context = "agent_card",
                                            toolCallId = j.toolCallId,
                                            fundingType = u32.fundingType,
                                        }
                                    )
                                end
                            end

                            for k, n in {"CanvasPosition", "AbsolutePosition", "AbsoluteWindowSize"} do
                                table.insert(u87, ((current:GetPropertyChangedSignal(n)):Connect(reportIfVisible)))
                            end

                            for m, i5 in {"AbsolutePosition", "AbsoluteSize"} do
                                table.insert(u87, ((current_2:GetPropertyChangedSignal(i5)):Connect(reportIfVisible)))
                            end

                            reportIfVisible()
                        end
                    end
                end

                return function() -- Line: 167; upvalues: u87 (val)
                    for i, j in u87 do
                        j:Disconnect()
                    end
                end
            end
        end,
        v4
    )

    return u41
end