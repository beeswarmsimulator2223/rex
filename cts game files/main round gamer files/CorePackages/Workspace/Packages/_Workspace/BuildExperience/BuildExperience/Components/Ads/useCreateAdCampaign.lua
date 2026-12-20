-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.useCreateAdCampaign
-- Decompile time: 17.52 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local HttpClient = require(Parent.HttpClient)
local React = require(Parent.React)

require(Parent.DataHydration.AdCampaignEligibility)
require(Parent.DataHydration.AdCampaigns)
require(Parent.DataHydration.CampaignStats)

local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAgentAdCampaignToolCallStatusFallback = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignToolCallStatusFallback)
local useRefreshAdsData = require(script.Parent.useRefreshAdsData)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)
local FFlagBuildAdsFundedNotCreatedError = (require(Parent.SharedFlags)).FFlagBuildAdsFundedNotCreatedError
local asPromise = HttpClient.asPromise
local classifyAdCampaignFailure = CreatorAgentChat.classifyAdCampaignFailure

return function(a1, a2, a3)
    -- Line: 76
    -- upvalues: sendBuildExperienceEvent (val), React (val), FFlagEnablePaidAds (val)
    -- upvalues: FFlagBuildAdsFundedNotCreatedError (val), useRefreshAdsData (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: HttpService (val), FFlagBuildAgentAdCampaignToolCallStatusFallback (val), asPromise (val)
    -- upvalues: CreatorAgentChat (val), classifyAdCampaignFailure (val)
    -- types: a1: number?, a2: string?, a3: table?
    local v1, v2, v3
    local u4 = a3

    if not u4 then
        u4 = {}
    end

    local sendEvent = u4.sendEvent

    if not sendEvent then
        sendEvent = sendBuildExperienceEvent
    end

    local v4, u12 = React.useState(false)
    local u16, u17 = React.useState(false)
    local u21 = React.useRef(nil)
    local u32 = nil
    local v5 = nil
    local v6 = nil
    local v7 = nil

    if FFlagEnablePaidAds then
        v1, v2 = React.useState(nil)
        u32 = v1
        v5 = v2
        v6 = React.useRef(nil)
        v7 = React.useRef(false)
    end

    v1 = nil
    v2 = nil

    if FFlagBuildAdsFundedNotCreatedError then
        local v8, v9 = React.useState(nil)
        v1 = v8
        v2 = v9
    end

    local u56 = v5
    local u58 = v2
    local u61 = v6
    local u64 = v7
    local u68 = React.useRef(false)
    local u72 = React.useRef(true)

    React.useEffect(
        function() -- Line: 113; upvalues: u72 (val)
            u72.current = true
            return function() -- Line: 115; upvalues: u72 (upval)
                u72.current = false
            end
        end,
        {}
    )

    local u84 = React.useCallback(
        function()
            -- Line: 122
            -- upvalues: u17 (val), FFlagEnablePaidAds (upval), u56 (val), FFlagBuildAdsFundedNotCreatedError (upval)
            -- upvalues: u58 (val)
            u17(false)

            if FFlagEnablePaidAds then
                u56(nil)
            end

            if FFlagBuildAdsFundedNotCreatedError then
                u58(nil)
            end
        end,
        {}
    )
    local v10 = u84

    if FFlagBuildAdsFundedNotCreatedError then
        v3 = {u16, u32, u84}
        v10 = React.useCallback(
            function() -- Line: 135; upvalues: u16 (val), u32 (ref), u84 (val)
                if u16 and u32 == "funded_not_created" then
                    return
                end

                u84()
            end,
            v3
        )
    end

    v3 = {a1, u84}
    React.useEffect(
        function() -- Line: 143; upvalues: u21 (val), FFlagEnablePaidAds (upval), u61 (val), u64 (val), u84 (val)
            u21.current = nil

            if FFlagEnablePaidAds then
                u61.current = nil
                u64.current = false
            end

            u84()
        end,
        v3
    )

    local u128 = useRefreshAdsData(
        a1,
        {
            includeEligibility = true,
            adCampaignsStore = u4.adCampaignsStore,
            campaignStatsStore = u4.campaignStatsStore,
            adCampaignEligibilityStore = u4.adCampaignEligibilityStore,
        }
    )
    local useCallback_3 = React.useCallback
    local v11 = {a1, a2, u128, sendEvent, u4.createCampaignAsync, u4.generateIdempotencyKey}

    return {
        createCampaign = useCallback_3(
            function(a1_2, a2_2, a3, a4)
                -- Line: 164
                -- upvalues: a1 (val), u68 (val), FFlagEnablePaidAds (upval), FFlagBuildAgentAdCampaignCard (upval)
                -- upvalues: u21 (val), u61 (val), u64 (val), u4 (val), HttpService (upval)
                -- upvalues: FFlagBuildAdsFundedNotCreatedError (upval), u58 (val), u12 (val), u17 (val)
                -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), asPromise (upval)
                -- upvalues: CreatorAgentChat (upval), sendEvent (val), a2 (val), u128 (val), u72 (val)
                -- upvalues: classifyAdCampaignFailure (upval), u56 (val)
                -- types: a2_2: function?, a3: string?, a4: table?
                if a1 ~= nil and a1 ~= 0 and not u68.current then
                    if FFlagEnablePaidAds and a1_2 == nil then
                        return
                    end

                    if FFlagBuildAgentAdCampaignCard and a4 ~= nil then
                        u21.current = a4.idempotencyKey
                        u61.current = a1_2
                    end

                    local current = if not FFlagEnablePaidAds then nil else u61.current
                    local v1 = false

                    if current ~= nil then
                        v1 = true

                        if current.paymentType == a1_2.paymentType then
                            v1 = current.campaignOption ~= a1_2.campaignOption
                        end
                    end

                    local current_2 = FFlagEnablePaidAds and u64.current

                    if v1 and not current_2 then
                        u21.current = nil
                    end

                    if u21.current == nil then
                        local generateIdempotencyKey = u4.generateIdempotencyKey
                        local v2 = u21
                        local v3 = if generateIdempotencyKey == nil then
                            HttpService:GenerateGUID(false)
                        else
                            generateIdempotencyKey()
                        v2.current = v3
                    end

                    if FFlagEnablePaidAds then
                        u61.current = a1_2
                    end

                    if FFlagBuildAdsFundedNotCreatedError then
                        u58(a1_2)
                    end

                    u68.current = true
                    u12(true)
                    u17(false)

                    local v4 = {universeId = a1, idempotencyKey = u21.current}

                    if FFlagEnablePaidAds and a1_2 ~= nil then
                        v4.selectedOption = a1_2
                    end

                    if FFlagBuildAgentAdCampaignToolCallStatusFallback and a3 ~= nil and a3 ~= "" then
                        v4.toolCallId = a3
                    end

                    local createCampaignAsync = u4.createCampaignAsync
                        or function(a1) -- Line: 227; upvalues: asPromise (upval), CreatorAgentChat (upval)
                            return asPromise(CreatorAgentChat.getCreatorAgentChatStore(false).adCampaignCreate(a1))
                        end
                    local idempotencyKey = v4.idempotencyKey
                    local u102 = if not FFlagBuildAgentAdCampaignCard then
                        nil
                    else
                        if v4.selectedOption == nil then
                            nil
                        else
                            table.clone(v4.selectedOption)

                    ;((createCampaignAsync(v4)):andThen(function(a1_2)
                        -- Line: 236
                        -- upvalues: sendEvent (upval), a1 (upval), a2 (upval), u21 (upval), FFlagEnablePaidAds (upval)
                        -- upvalues: u61 (upval), u64 (upval), u128 (upval), u68 (upval), u72 (upval), u12 (upval)
                        -- upvalues: FFlagBuildAdsFundedNotCreatedError (upval), u58 (upval)
                        -- upvalues: FFlagBuildAgentAdCampaignCard (upval), a2_2 (val), idempotencyKey (val), u102 (val)
                        local v1 = sendEvent
                        local v2 = {campaignId = a1_2.campaignId}

                        v1(
                            "AD_CAMPAIGN_CREATE_SUCCESS",
                            {universeId = a1, conversationId = a2},
                            v2
                        )

                        u21.current = nil

                        if FFlagEnablePaidAds then
                            u61.current = nil
                            u64.current = false
                        end

                        u128()

                        u68.current = false

                        if u72.current then
                            u12(false)

                            if FFlagBuildAdsFundedNotCreatedError then
                                u58(nil)
                            end
                        end

                        if FFlagBuildAgentAdCampaignCard and a2_2 ~= nil then
                            pcall(a2_2, a1_2.campaignId, idempotencyKey, u102)
                        end
                    end)):catch(function(a1_2)
                        -- Line: 259
                        -- upvalues: sendEvent (upval), a1 (upval), a2 (upval), u68 (upval), FFlagEnablePaidAds (upval)
                        -- upvalues: classifyAdCampaignFailure (upval), u64 (upval)
                        -- upvalues: FFlagBuildAdsFundedNotCreatedError (upval), u72 (upval), u17 (upval), u56 (upval)
                        -- upvalues: u58 (upval), u12 (upval), FFlagBuildAgentAdCampaignCard (upval), a4 (val)
                        local v1 = sendEvent
                        local v2 = {error = tostring(a1_2)}

                        v1(
                            "AD_CAMPAIGN_CREATE_FAILURE",
                            {universeId = a1, conversationId = a2},
                            v2
                        )

                        u68.current = false
                        local kind = if not FFlagEnablePaidAds then
                            nil
                        else
                            classifyAdCampaignFailure(a1_2).kind

                        if FFlagEnablePaidAds and kind == "unknown" then
                            u64.current = true
                        end

                        if FFlagBuildAdsFundedNotCreatedError and kind == "funded_not_created" then
                            u64.current = true
                        end

                        if u72.current then
                            u17(true)

                            if FFlagEnablePaidAds then
                                u56(kind)
                            end

                            if FFlagBuildAdsFundedNotCreatedError and kind ~= "funded_not_created" then
                                u58(nil)
                            end

                            u12(false)
                        end

                        if FFlagBuildAgentAdCampaignCard and a4 ~= nil then
                            pcall(a4.onFailed, kind)
                        end
                    end)
                end
            end,
            v11
        ),
        clearCreateError = u84,
        dismissCreateError = v10,
        refresh = u128,
        isCreatePending = v4,
        hasCreateError = u16,
        createErrorKind = if not FFlagEnablePaidAds then nil else u32,
        attemptedOption = if not FFlagBuildAdsFundedNotCreatedError then nil else v1,
    }
end