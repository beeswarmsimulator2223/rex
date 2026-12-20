-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.useAgentAdCampaignChatViewModel
-- Decompile time: 55.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Players = game:GetService("Players")
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.CreatorAgentChat)
require(BuildExperience.Chat.chatTypes)

local useCreateAdCampaign = require(BuildExperience.Components.Ads.useCreateAdCampaign)
local GetAdUpsellEventStore = require(BuildExperience.Stores.GetAdUpsellEventStore)
local GetAgentAdCampaignStore = require(BuildExperience.Stores.GetAgentAdCampaignStore)

require(BuildExperience.Stores.GetAgentAdCampaignStore.createAgentAdCampaignStore)

local AdCampaignToolCallStatus = require(Parent.DataHydration.AdCampaignToolCallStatus)
local AdCampaigns = require(Parent.DataHydration.AdCampaigns)
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

require(BuildExperience.Storage.createAdCampaignCardStorage)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local adCampaignScheduleUtils = require(BuildExperience.Components.Ads.adCampaignScheduleUtils)
local adCampaignEligibilityUtils = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildAgentAdCampaignToolCallStatusFallback = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignToolCallStatusFallback)

local function persistenceFor(a1) -- Line: 40
    return {get = a1.getAdCampaignCard, save = a1.recordAdCampaignAttempt}
end

local function hasFailedBackendAttempt(a1, a2)
    -- Line: 44
    -- upvalues: AdCampaignToolCallStatus (val)
    -- types: a1: number, a2: string
    local v1 = AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).getToolCallStatus(a1, a2).data(false)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.status == "failed"
    end

    return v2
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: GetAdUpsellEventStore (val), SignalsReact (val), GetAgentAdCampaignStore (val), AdCampaigns (val)
    -- upvalues: Players (val), React (val), useCreateAdCampaign (val)
    -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (val), adCampaignScheduleUtils (val)
    -- upvalues: LocalizationStrings (val), FFlagBuildAgentAdCampaignToolCallStatusFallback (val)
    -- upvalues: AdCampaignToolCallStatus (val), Signals (val), AdCampaignEligibility (val)
    -- upvalues: adCampaignEligibilityUtils (val), sendBuildExperienceEvent (val)
    -- types: a1: table, a2: number?
    local v1
    local u4 = GetAdUpsellEventStore(false)
    local v2 = SignalsReact.useSignalState(u4.getAdCampaignRevision)
    local u11 = GetAgentAdCampaignStore(false)
    local u15 = SignalsReact.useSignalState(u11.getAttempts)
    local u19 = AdCampaigns.getAdCampaignsStore(false)
    local u25 = SignalsReact.useSignalState(u19.getAdCampaigns().data)
    local LocalPlayer = Players.LocalPlayer
    local UserId = a2

    if not UserId then
        UserId = if LocalPlayer == nil then
            nil
        else
            if not (0 < LocalPlayer.UserId) then nil else LocalPlayer.UserId
    end

    local u36, u37 = React.useState(nil)
    local u41 = React.useRef(nil)
    local v3 = if u36 == nil then nil else u15[u36.toolCallId]
    local u53 = useCreateAdCampaign(a1.universeId, a1.sessionId)
    local v4, u58 = React.useState(false)
    local u64, u65 = React.useState(DateTime.now().UnixTimestampMillis)
    local u69 = React.useRef(true)
    local v5 = {
        universeId = a1.universeId,
        sessionId = a1.sessionId,
        isPageVisible = a1.isPageVisible,
        userId = UserId,
    }
    local u79 = React.useRef(v5)
    u79.current = v5
    local u83 = React.useRef(a1.isPageVisible)
    local u89 = if not FFlagBuildAgentAdCampaignRefreshEligibility then nil else React.useRef(nil)
    local u95 = if not FFlagBuildAgentAdCampaignRefreshEligibility then nil else React.useRef(nil)
    local u104 = nil
    local u105 = nil

    if FFlagBuildAgentAdCampaignRefreshEligibility then
        local v6, v7 = React.useState(nil)
        u104 = v6
        u105 = v7
        local useEffect = React.useEffect
        v1 = {a1.universeId, a1.sessionId, a1.isPageVisible, UserId, u89, u105}

        useEffect(
            function() -- Line: 88; upvalues: u105 (ref), u89 (val)
                u105(nil)
                return function() -- Line: 90; upvalues: u89 (upval)
                    local current = u89.current
                    u89.current = nil

                    if current ~= nil and current.timer ~= nil then
                        task.cancel(current.timer)
                    end
                end
            end,
            v1
        )
    end

    React.useEffect(
        function() -- Line: 109; upvalues: u69 (val)
            u69.current = true
            return function() -- Line: 111; upvalues: u69 (upval)
                u69.current = false
            end
        end,
        {}
    )

    local useEffect_3 = React.useEffect
    v1 = {a1.universeId, a1.sessionId, UserId}

    useEffect_3(
        function() -- Line: 115; upvalues: u41 (val), u37 (val)
            u41.current = nil
            u37(nil)
        end,
        v1
    )

    local useEffect_4 = React.useEffect
    v1 = {a1.isPageVisible, u4}

    useEffect_4(
        function() -- Line: 119; upvalues: a1 (val), u4 (val)
            if a1.isPageVisible then
                u4.retryAdCampaignCardWrites()
            end
        end,
        v1
    )

    local useMemo = React.useMemo
    v1 = {a1.sessionId, a1.universeId, u4, v2, UserId}
    local u177 = useMemo(
        function() -- Line: 125; upvalues: a1 (val), u4 (val), UserId (val)
            local v1 = {}

            if a1.sessionId ~= nil then
                local records = u4.listAdCampaignCards(a1.sessionId).records
                local v2 = nil
                local v3 = nil

                for i, j in records, v2, v3 do
                    if j.userId == nil then
                        if j.universeId == a1.universeId then
                            v1[j.toolCallId] = j
                        end
                    elseif j.userId == UserId and j.universeId == a1.universeId then
                        v1[j.toolCallId] = j
                    end
                end
            end

            return v1
        end,
        v1
    )
    local v8 = {u177}
    local u183 = React.useMemo(
        function() -- Line: 139; upvalues: u177 (val)
            local v1 = {}

            for i, j in u177 do
                if j.campaignId ~= nil then
                    v1[i] = j
                end
            end

            return v1
        end,
        v8
    )
    local useEffect_5 = React.useEffect
    local v9 = {u183, a1.isPageVisible, u19}

    useEffect_5(
        function() -- Line: 148; upvalues: a1 (val), u183 (val), u19 (val)
            if a1.isPageVisible and next(u183) ~= nil then
                u19.getAndFetchAdCampaigns()
            end
        end,
        v9
    )

    local useMemo_3 = React.useMemo
    v9 = {u183, u25, a1.universeId}
    local u211 = useMemo_3(
        function() -- Line: 153; upvalues: u25 (val), a1 (val), u183 (val), adCampaignScheduleUtils (upval)
            local v1, v2, v3
            local v4 = {}

            for i, j in u25 or {} do
                if j.targetUniverseId == tostring(a1.universeId) then
                    v4[j.id] = j
                end
            end

            local v5 = {}
            local v6 = nil
            local v7 = nil

            for k, n in u183, v6, v7 do
                v1 = v4[n.campaignId]

                if v1 ~= nil then
                    v2 = adCampaignScheduleUtils.toStartMs(v1.schedule.startTime)

                    if v2 > 0 and 0 < v1.schedule.durationInDays then
                        v3 = {startMs = v2, durationDays = v1.schedule.durationInDays}
                        v5[k] = v3
                    end
                elseif n.userId == nil then
                    if n.durationDays ~= nil then
                        v2 = {startMs = n.createdAtMs, durationDays = n.durationDays}
                        v5[k] = v2
                    end
                elseif n.idempotencyKey ~= k and n.durationDays ~= nil then
                    v2 = {startMs = n.createdAtMs, durationDays = n.durationDays}
                    v5[k] = v2
                end
            end

            return v5
        end,
        v9
    )
    local useEffect_6 = React.useEffect
    local v10 = {a1.isPageVisible}

    useEffect_6(
        function() -- Line: 178; upvalues: u83 (val), a1 (val), u65 (val)
            local current = u83.current
            u83.current = a1.isPageVisible

            if a1.isPageVisible and not current then
                u65(DateTime.now().UnixTimestampMillis)
            end
        end,
        v10
    )

    local useEffect_7 = React.useEffect
    v10 = {u211, a1.isPageVisible, u64}

    useEffect_7(
        function() -- Line: 185; upvalues: a1 (val), u211 (val), adCampaignScheduleUtils (upval), u64 (val), u65 (val)
            local v1

            if not a1.isPageVisible then
                return
            end

            local v2 = (1 / 0)

            for i, j in u211 do
                v1 = adCampaignScheduleUtils.campaignEndExclusiveMs(j.startMs, j.durationDays)

                if u64 < v1 then
                    v2 = math.min(v2, v1)
                end
            end

            if v2 == (1 / 0) then
                return
            end

            local u14 = nil
            u14 = task.delay(
                math.max(0, v2 - (DateTime.now()).UnixTimestampMillis) / 1000,
                function() -- Line: 200; upvalues: u14 (ref), u65 (upval)
                    u14 = nil
                    u65(DateTime.now().UnixTimestampMillis)
                end
            )

            return function() -- Line: 204; upvalues: u14 (ref)
                if u14 ~= nil then
                    task.cancel(u14)
                end
            end
        end,
        v10
    )

    v10 = {u183, u211, u64, u104}
    v8 = React.useCallback(
        function(a1)
            -- Line: 211
            -- upvalues: u183 (val), FFlagBuildAgentAdCampaignRefreshEligibility (upval), u104 (ref), u211 (val)
            -- upvalues: u64 (val), adCampaignScheduleUtils (upval), LocalizationStrings (upval)
            -- types: a1: string
            local v1 = u183[a1]

            if v1 ~= nil and v1.campaignId ~= nil then
                local v2 = u211[a1]
                return {
                    campaignId = v1.campaignId,
                    variant = if v2 ~= nil then
                        if not (adCampaignScheduleUtils.campaignEndExclusiveMs(v2.startMs, v2.durationDays)
                            <= u64) then
                            "active"
                        else
                            "complete"
                    else
                        nil,
                    campaignStartDate = if v2 == nil then
                        nil
                    else
                        LocalizationStrings.formatAdCampaignSheetLocalDate(v2.startMs),
                    campaignEndDate = if v2 == nil then
                        nil
                    else
                        LocalizationStrings.formatAdCampaignSheetLocalDate(adCampaignScheduleUtils.campaignEndMs(v2.startMs, v2.durationDays)),
                }
            end

            if FFlagBuildAgentAdCampaignRefreshEligibility and u104 ~= nil and u104.toolCallId == a1 then
                return {eligibilityStatus = u104.status}
            end

            return nil
        end,
        v10
    )
    local useCallback_2 = React.useCallback
    local v11 = {a1.isPageVisible, u15, u104}
    v9 = useCallback_2(
        function(a1_2)
            -- Line: 243
            -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval), u104 (ref), u15 (val), a1 (val)
            -- types: a1_2: string
            if FFlagBuildAgentAdCampaignRefreshEligibility and u104 ~= nil and u104.status == "loading" then
                return true
            end

            local v1 = u15[a1_2]
            local isPending = not a1.isPageVisible

            if not isPending then
                isPending = false

                if v1 ~= nil then
                    isPending = v1.isPending
                end
            end

            return isPending
        end,
        v11
    )
    local v12 = {u11, u4}
    local u272 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 256
            -- upvalues: u4 (val), u11 (val), u41 (val), u79 (val), u69 (val), u37 (val)
            -- types: a2: string, a3: string?
            if a3 ~= nil and a3 ~= a1.idempotencyKey then
                return false
            end

            local v1 = table.clone(a1)
            v1.campaignId = a2
            v1.phase = "created"
            v1.updatedAtMs = math.max(a1.updatedAtMs, (DateTime.now()).UnixTimestampMillis)
            local v2, v3 = u4.recordAdCampaignCreatedReceipt(v1)

            if not v2 and not v3 then
                return false
            end

            u11.completeDurable(a1)

            local current = u41.current
            local current_2 = u79.current

            if u69.current
                and current ~= nil
                and current.toolCallId == a1.toolCallId
                and current.universeId == a1.universeId
                and current.sessionId == a1.sessionId
                and current_2.universeId == a1.universeId
                and current_2.sessionId == a1.sessionId
                and current_2.userId == a1.userId then
                u41.current = nil
                u37(nil)
            end

            return v3
        end,
        v12
    )
    local useEffect_8 = React.useEffect
    local v13 = {u177, u15, UserId, u272, u53.refresh}

    useEffect_8(
        function()
            -- Line: 289
            -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), UserId (val), u177 (val), u15 (val)
            -- upvalues: AdCampaignToolCallStatus (upval), Signals (upval), u272 (val), u53 (val)
            if FFlagBuildAgentAdCampaignToolCallStatusFallback and UserId ~= nil then
                local v1
                local u31 = {}
                local v2 = nil
                local v3 = nil

                for i, j in u177, v2, v3 do
                    if j.userId == UserId and j.campaignId == nil then
                        v1 = u15[j.toolCallId]

                        if v1 == nil or not v1.isPending then
                            local u30 = AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).getAndFetchToolCallStatus(UserId, j.toolCallId)
                            table.insert(
                                u31,
                                (Signals.createEffect(function(a1)
                                    -- Line: 306
                                    -- upvalues: u30 (val), u272 (upval), j (val), u53 (upval)
                                    local v1 = u30.data(a1)

                                    if u30.status(a1) == "Ready"
                                        and v1 ~= nil
                                        and v1.campaignId ~= nil
                                        and u272(j, v1.campaignId) then
                                        u53.refresh()
                                    end
                                end))
                            )
                        end
                    end
                end

                return function() -- Line: 316; upvalues: u31 (val)
                    for i, j in u31 do
                        j()
                    end
                end
            end
        end,
        v13
    )

    local useCallback_4 = React.useCallback
    v13 = {
        a1.isPageVisible,
        a1.universeId,
        a1.sessionId,
        u183,
        u4,
        u11,
        u53.clearCreateError,
        UserId,
        u58,
        u95,
    }
    local u305 = useCallback_4(
        function(a1_2, a2)
            -- Line: 324
            -- upvalues: UserId (val), u79 (val), a1 (val), u183 (val), u41 (val), u4 (val), u11 (val), u58 (val)
            -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval)
            -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), AdCampaignToolCallStatus (upval)
            -- upvalues: u95 (val), u37 (val), u53 (val)
            -- types: a1_2: string
            if UserId ~= nil and u79.current.userId == UserId then
                if a1.isPageVisible
                    and a1.universeId ~= nil
                    and a1.universeId ~= 0
                    and a1.sessionId ~= nil
                    and a1_2 ~= ""
                    and u183[a1_2] == nil
                    and u79.current.universeId == a1.universeId
                    and u79.current.sessionId == a1.sessionId
                    and u79.current.isPageVisible
                    and u41.current == nil then
                    local v1

                    if a2.feedback == nil and a2.plays == nil then
                        return "ignored"
                    end

                    local record = u4.getAdCampaignCard(a1.sessionId, a1_2).record

                    if record ~= nil
                        and record.universeId == a1.universeId
                        and record.campaignId ~= nil then
                        return "ignored"
                    end

                    local restore = u11.restore
                    local v2 = {
                        universeId = a1.universeId,
                        sessionId = a1.sessionId,
                        toolCallId = a1_2,
                        offers = a2,
                        runStartTimeMs = DateTime.now().UnixTimestampMillis,
                    }
                    local v3 = {get = u4.getAdCampaignCard, save = u4.recordAdCampaignAttempt}

                    if not restore(v2, UserId, v3) then
                        u58(true)
                        return "failed"
                    end

                    u58(false)

                    local v4 = u11.getAttempts(false)[a1_2]

                    if FFlagBuildAgentAdCampaignRefreshEligibility
                        and FFlagBuildAgentAdCampaignToolCallStatusFallback
                        and v4 == nil then
                        v3 = AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).getToolCallStatus(UserId, a1_2).data(false)
                        v2 = false

                        if v3 ~= nil then
                            v2 = v3.status == "failed"
                        end

                        if v2 then
                            return "failed"
                        end
                    end

                    if v4 == nil then
                        if v4 == nil then
                            v2 = {
                                universeId = a1.universeId,
                                sessionId = a1.sessionId,
                                toolCallId = a1_2,
                            }
                            v2.offers = {
                                feedback = if a2.feedback == nil then nil else table.clone(a2.feedback),
                                plays = if a2.plays == nil then nil else table.clone(a2.plays),
                            }
                            v2.runStartTimeMs = DateTime.now().UnixTimestampMillis
                        else
                            v2 = u11.getRetrySelection(v4, DateTime.now().UnixTimestampMillis)
                        end

                        if FFlagBuildAgentAdCampaignRefreshEligibility and v4 ~= nil then
                            v1 = u11.getRetryOffers(v4, a2)

                            if v1 == nil then
                                return "failed"
                            end

                            v2 = table.clone(v2)
                            v2.offers = v1
                        end

                        if FFlagBuildAgentAdCampaignRefreshEligibility then
                            u95.current = if v4 == nil then
                                nil
                            else
                                if not u11.canReplaceRejectedAttempt(v4) then nil else v4
                        end

                        u41.current = v2
                        u37(v2)
                        u53.clearCreateError()

                        return "opened"
                    end

                    if not v4.isPending
                        and v4.userId == UserId
                        and v4.universeId == a1.universeId
                        and v4.sessionId == a1.sessionId then
                        if v4 == nil then
                            v2 = {
                                universeId = a1.universeId,
                                sessionId = a1.sessionId,
                                toolCallId = a1_2,
                            }
                            v2.offers = {
                                feedback = if a2.feedback == nil then nil else table.clone(a2.feedback),
                                plays = if a2.plays == nil then nil else table.clone(a2.plays),
                            }
                            v2.runStartTimeMs = DateTime.now().UnixTimestampMillis
                        else
                            v2 = u11.getRetrySelection(v4, DateTime.now().UnixTimestampMillis)
                        end

                        if FFlagBuildAgentAdCampaignRefreshEligibility and v4 ~= nil then
                            v1 = u11.getRetryOffers(v4, a2)

                            if v1 == nil then
                                return "failed"
                            end

                            v2 = table.clone(v2)
                            v2.offers = v1
                        end

                        if FFlagBuildAgentAdCampaignRefreshEligibility then
                            u95.current = if v4 == nil then
                                nil
                            else
                                if not u11.canReplaceRejectedAttempt(v4) then nil else v4
                        end

                        u41.current = v2
                        u37(v2)
                        u53.clearCreateError()

                        return "opened"
                    end

                    return "ignored"
                end

                return "ignored"
            end

            return "ignored"
        end,
        v13
    )
    local useCallback_5 = React.useCallback
    local v14 = {u305, a1.universeId, a1.sessionId, UserId, u4, u11, u89, u105}
    v12 = useCallback_5(
        function(a1_2, a2)
            -- Line: 427
            -- upvalues: FFlagBuildAgentAdCampaignRefreshEligibility (upval), u305 (val), u79 (val), u69 (val)
            -- upvalues: UserId (val), a1 (val), u41 (val), u89 (val), u4 (val), u11 (val), u105 (ref)
            -- upvalues: AdCampaignEligibility (upval), adCampaignEligibilityUtils (upval)
            -- types: a1_2: string
            if not FFlagBuildAgentAdCampaignRefreshEligibility then
                u305(a1_2, a2)
                return
            end

            local current = u79.current

            if u69.current
                and current.isPageVisible
                and current.universeId ~= nil
                and current.universeId ~= 0
                and current.sessionId ~= nil
                and UserId ~= nil
                and current.userId == UserId
                and current.universeId == a1.universeId
                and current.sessionId == a1.sessionId
                and a1_2 ~= ""
                and u41.current == nil
                and u89.current == nil then
                local record = u4.getAdCampaignCard(current.sessionId, a1_2).record
                local v1 = u11.getAttempts(false)[a1_2]

                if record ~= nil and record.campaignId ~= nil then
                    return
                end

                if v1 ~= nil and v1.isPending then
                    return
                end

                local u42 = {}
                u89.current = u42

                u105({status = "loading", toolCallId = a1_2})

                local function isCurrent()
                    -- Line: 457
                    -- upvalues: u79 (upval), u69 (upval), u89 (upval), u42 (val), current (val)
                    local current_2 = u79.current
                    local current_3 = u69.current

                    if current_3 then
                        current_3 = false

                        if u89.current == u42 then
                            current_3 = current_2.isPageVisible

                            if current_3 then
                                current_3 = false

                                if current_2.universeId == current.universeId then
                                    current_3 = false

                                    if current_2.sessionId == current.sessionId then
                                        current_3 = current_2.userId == current.userId
                                    end
                                end
                            end
                        end
                    end

                    return current_3
                end

                u42.timer = task.delay(
                    15,
                    function()
                        -- Line: 466
                        -- upvalues: u42 (val), u79 (upval), u69 (upval), u89 (upval), current (val), u105 (upval)
                        -- upvalues: a1_2 (val)
                        u42.timer = nil
                        local current_2 = u79.current
                        local current_3 = u69.current

                        if current_3 then
                            current_3 = false

                            if u89.current == u42 then
                                current_3 = current_2.isPageVisible

                                if current_3 then
                                    current_3 = false

                                    if current_2.universeId == current.universeId then
                                        current_3 = false

                                        if current_2.sessionId == current.sessionId then
                                            current_3 = current_2.userId == current.userId
                                        end
                                    end
                                end
                            end
                        end

                        if current_3 then
                            u89.current = nil
                            u105({status = "failed", toolCallId = a1_2})
                        end
                    end
                )

                ;(AdCampaignEligibility.getAdCampaignEligibilityStore(false)).fetchEligibility(
                    current.universeId,
                    function(a1)
                        -- Line: 474
                        -- upvalues: u79 (upval), u69 (upval), u89 (upval), u42 (val), current (val), u105 (upval)
                        -- upvalues: a1_2 (val), adCampaignEligibilityUtils (upval), u305 (upval)
                        local v1
                        local current_2 = u79.current
                        local current_3 = u69.current

                        if current_3 then
                            current_3 = false

                            if u89.current == u42 then
                                current_3 = current_2.isPageVisible

                                if current_3 then
                                    current_3 = false

                                    if current_2.universeId == current.universeId then
                                        current_3 = false

                                        if current_2.sessionId == current.sessionId then
                                            current_3 = current_2.userId == current.userId
                                        end
                                    end
                                end
                            end
                        end

                        if not current_3 then
                            return
                        end

                        if u42.timer ~= nil then
                            task.cancel(u42.timer)

                            u42.timer = nil
                        end

                        if a1 == nil then
                            u89.current = nil
                            u105({status = "failed", toolCallId = a1_2})

                            return
                        end

                        if (if a1.cardType == "none" then
                            nil
                        else
                            if not adCampaignEligibilityUtils.canCreateCampaign(a1) then
                                nil
                            else
                                adCampaignEligibilityUtils.getSelectableOffers(a1))
                            == nil then
                            u89.current = nil
                            u105({status = "unavailable", toolCallId = a1_2})

                            return
                        end

                        local v2 = u305(a1_2, v1)
                        u89.current = nil

                        u105(
                            if v2 ~= "failed" then nil else {status = "failed", toolCallId = a1_2}
                        )
                    end
                )
            end
        end,
        v14
    )
    local useCallback_6 = React.useCallback
    local v15 = {u53.isCreatePending, u36}
    v13 = useCallback_6(
        function() -- Line: 515; upvalues: u53 (val), u36 (val), u41 (val), u37 (val)
            if not u53.isCreatePending and u36 ~= nil and u41.current == u36 then
                u41.current = nil
                u37(nil)
            end
        end,
        v15
    )
    local isPageVisible = false

    if u36 ~= nil then
        isPageVisible = false

        if u36.universeId == a1.universeId then
            isPageVisible = false

            if u36.sessionId == a1.sessionId then
                isPageVisible = a1.isPageVisible
            end
        end
    end

    local useCallback_7 = React.useCallback
    local v16 = {
        u36,
        u11,
        u272,
        UserId,
        isPageVisible,
        u183,
        u53.isCreatePending,
        u53.createCampaign,
        u4,
        u58,
        u105,
    }
    v15 = useCallback_7(
        function(a1)
            -- Line: 527
            -- upvalues: UserId (val), u79 (val), u36 (val), u41 (val), isPageVisible (val), u53 (val), u183 (val)
            -- upvalues: u11 (val), u4 (val), u58 (val), FFlagBuildAgentAdCampaignRefreshEligibility (upval)
            -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), AdCampaignToolCallStatus (upval)
            -- upvalues: u37 (val), u105 (ref), sendBuildExperienceEvent (upval), u272 (val)
            if UserId ~= nil and u79.current.userId == UserId then
                if u36 ~= nil
                    and u41.current == u36
                    and a1 ~= nil
                    and isPageVisible
                    and u79.current.isPageVisible
                    and u79.current.universeId == u36.universeId
                    and u79.current.sessionId == u36.sessionId
                    and not u53.isCreatePending
                    and u183[u36.toolCallId] == nil then
                    local feedback = if a1.campaignOption ~= "feedback" then
                        u36.offers.plays
                    else
                        u36.offers.feedback

                    if feedback ~= nil and feedback.fundingType == a1.paymentType then
                        local createCampaign, toolCallId_2, u175, v1, v2, v3
                        local v4 = (u11.getAttempts(false))[u36.toolCallId]

                        if v4 ~= nil and v4.isPending then
                            return
                        end

                        local v5 = u4

                        if not u11.restore(
                            u36,
                            UserId,
                            {
                                get = v5.getAdCampaignCard,
                                save = v5.recordAdCampaignAttempt,
                            }
                        ) then
                            u58(true)
                            return
                        end

                        local v6 = (u11.getAttempts(false))[u36.toolCallId]

                        if FFlagBuildAgentAdCampaignRefreshEligibility
                            and FFlagBuildAgentAdCampaignToolCallStatusFallback
                            and v6 == nil then
                            v2 = UserId
                            local toolCallId = u36.toolCallId
                            v5 = AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).getToolCallStatus(v2, toolCallId).data(false)
                            v1 = false

                            if v5 ~= nil then
                                v1 = v5.status == "failed"
                            end

                            if v1 then
                                u41.current = nil
                                u37(nil)
                                u105({status = "failed", toolCallId = u36.toolCallId})

                                return
                            end
                        end

                        if v6 == nil then
                            v3 = u4
                            u175 = u11.startDurable(
                                u36,
                                a1,
                                UserId,
                                {
                                    get = v3.getAdCampaignCard,
                                    save = v3.recordAdCampaignAttempt,
                                }
                            )

                            u58(u175 == nil)

                            if u175 == nil then
                                return
                            end

                            sendBuildExperienceEvent(
                                "AD_UPSELL_CREATE_CONFIRM_CLICK",
                                {
                                    universeId = u36.universeId,
                                    conversationId = u36.sessionId,
                                },
                                {
                                    context = "agent_card",
                                    fundingType = a1.paymentType,
                                    campaignOption = a1.campaignOption,
                                }
                            )

                            createCampaign = u53.createCampaign
                            toolCallId_2 = if not FFlagBuildAgentAdCampaignToolCallStatusFallback then
                                nil
                            else
                                u36.toolCallId
                            v3 = {
                                idempotencyKey = u175.idempotencyKey,
                                onFailed = function(a1)
                                    -- Line: 629
                                    -- upvalues: u11 (upval), u175 (val), u4 (upval)
                                    -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), UserId (upval)
                                    -- upvalues: AdCampaignToolCallStatus (upval)
                                    local v1 = u4

                                    if u11.finishDurable(
                                            u175,
                                            a1,
                                            {
                                                get = v1.getAdCampaignCard,
                                                save = v1.recordAdCampaignAttempt,
                                            }
                                        )
                                        and FFlagBuildAgentAdCampaignToolCallStatusFallback
                                        and UserId ~= nil then
                                        AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).fetchToolCallStatus(UserId, u175.toolCallId)
                                    end
                                end,
                            }

                            createCampaign(
                                a1,
                                function(a1, a2, a3) -- Line: 621; upvalues: u272 (upval), u11 (upval), u175 (val)
                                    if a3 ~= nil then
                                        u272(u11.toRecord(u175), a1, a2)
                                    end
                                end,
                                toolCallId_2,
                                v3
                            )

                            return
                        end

                        v1 = u11.getRetrySelection(v6, u36.runStartTimeMs)

                        if FFlagBuildAgentAdCampaignRefreshEligibility then
                            v2 = u11.getRetryOffers(v6, u36.offers)

                            if v2 == nil then
                                u41.current = nil
                                u37(nil)
                                u105({status = "failed", toolCallId = u36.toolCallId})

                                return
                            end

                            if v2[a1.campaignOption] == nil then
                                return
                            end

                            v1 = table.clone(v1)
                            v1.offers = v2
                        end

                        local feedback_2 = if a1.campaignOption ~= "feedback" then
                            v1.offers.plays
                        else
                            v1.offers.feedback

                        if u36.runStartTimeMs == v1.runStartTimeMs
                            and feedback_2 ~= nil
                            and feedback.fundingType == feedback_2.fundingType
                            and feedback.durationDays == feedback_2.durationDays
                            and feedback.priceRobux == feedback_2.priceRobux then
                            v3 = u4
                            u175 = u11.startDurable(
                                u36,
                                a1,
                                UserId,
                                {
                                    get = v3.getAdCampaignCard,
                                    save = v3.recordAdCampaignAttempt,
                                }
                            )

                            u58(u175 == nil)

                            if u175 == nil then
                                return
                            end

                            sendBuildExperienceEvent(
                                "AD_UPSELL_CREATE_CONFIRM_CLICK",
                                {
                                    universeId = u36.universeId,
                                    conversationId = u36.sessionId,
                                },
                                {
                                    context = "agent_card",
                                    fundingType = a1.paymentType,
                                    campaignOption = a1.campaignOption,
                                }
                            )

                            createCampaign = u53.createCampaign
                            toolCallId_2 = if not FFlagBuildAgentAdCampaignToolCallStatusFallback then
                                nil
                            else
                                u36.toolCallId
                            v3 = {
                                idempotencyKey = u175.idempotencyKey,
                                onFailed = function(a1)
                                    -- Line: 629
                                    -- upvalues: u11 (upval), u175 (val), u4 (upval)
                                    -- upvalues: FFlagBuildAgentAdCampaignToolCallStatusFallback (upval), UserId (upval)
                                    -- upvalues: AdCampaignToolCallStatus (upval)
                                    local v1 = u4

                                    if u11.finishDurable(
                                            u175,
                                            a1,
                                            {
                                                get = v1.getAdCampaignCard,
                                                save = v1.recordAdCampaignAttempt,
                                            }
                                        )
                                        and FFlagBuildAgentAdCampaignToolCallStatusFallback
                                        and UserId ~= nil then
                                        AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false).fetchToolCallStatus(UserId, u175.toolCallId)
                                    end
                                end,
                            }

                            createCampaign(
                                a1,
                                function(a1, a2, a3) -- Line: 621; upvalues: u272 (upval), u11 (upval), u175 (val)
                                    if a3 ~= nil then
                                        u272(u11.toRecord(u175), a1, a2)
                                    end
                                end,
                                toolCallId_2,
                                v3
                            )

                            return
                        end

                        u41.current = v1
                        u37(v1)
                        u58(false)
                    end
                end
            end
        end,
        v16
    )
    local offers = if u36 == nil then nil else u36.offers

    if FFlagBuildAgentAdCampaignRefreshEligibility
        and v3 ~= nil
        and offers ~= nil
        and not v3.isPending then
        offers = u11.getRetryOffers(v3, offers) or offers
    end

    local selectedOption = if v3 == nil then nil else v3.selectedOption
    local v17 = v3

    if FFlagBuildAgentAdCampaignRefreshEligibility and v17 == u95.current then
        v17 = nil
    end

    if FFlagBuildAgentAdCampaignRefreshEligibility
        and selectedOption ~= nil
        and offers ~= nil
        and offers[selectedOption.campaignOption] == nil then
        selectedOption = nil
    end

    local v18 = {isSheetOpen = isPageVisible}
    local isCreatePending = u53.isCreatePending

    if not isCreatePending then
        isCreatePending = false

        if v3 ~= nil then
            isCreatePending = v3.isPending
        end
    end

    v18.isCreatePending = isCreatePending
    v18.hasCreateError = not (v17 == nil) and not v17.isPending or v4
    local failureKind = if v17 == nil then u53.createErrorKind else v17.failureKind
    v18.createErrorKind = failureKind
    v18.campaignOffers = offers
    v18.attemptedOption = selectedOption
    v18.runStartTimeMs = if u36 == nil then nil else u36.runStartTimeMs
    v18.onOfferSelected = v12
    v18.isCreateDisabled = v9
    v18.getCardState = v8
    v18.onSheetClose = v13
    v18.onSheetCreate = v15

    return v18
end