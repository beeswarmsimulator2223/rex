-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAgentAdCampaignStore.createAgentAdCampaignStore
-- Decompile time: 22.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")

require(Parent.Signals)

local SignalsUtils = require(Parent.SignalsUtils)
require(Parent.DataHydration.CreatorAgentChat)
require(BuildExperience.Storage.createAdCampaignCardStorage)

local FFlagBuildAgentAdCampaignRefreshEligibility = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignRefreshEligibility)
local FFlagBuildAdsFundedNotCreatedError = (require(Parent.SharedFlags)).FFlagBuildAdsFundedNotCreatedError

local function hasToolCallIdempotency(a1) -- Line: 38
    return a1.idempotencyKey == a1.toolCallId
end

local function isWithinReplayWindow(a1) -- Line: 42
    local v1 = DateTime.now().UnixTimestampMillis - (a1.attemptStartedAtMs or 0)
    local v2 = false

    if v1 >= 0 then
        v2 = v1 < 82800000
    end

    return v2
end

local function isDefinitiveFailure(a1) -- Line: 47
    local v1 = not a1.isPending

    if v1 then
        v1 = false

        if a1.hasAmbiguousFailure == false then
            v1 = false

            if a1.failureKind ~= nil then
                v1 = a1.failureKind ~= "unknown"
            end
        end
    end

    return v1
end

local function canReplaceRejectedAttempt(a1) -- Line: 54
    local v1 = not a1.isPending

    if v1 then
        v1 = false

        if a1.hasAmbiguousFailure == false then
            v1 = false

            if a1.failureKind ~= nil then
                v1 = a1.failureKind ~= "unknown"
            end
        end
    end

    if v1 then
        v1 = a1.failureKind ~= "payment_required"
    end

    return v1
end

local function getRetrySelection(a1, a2) -- Line: 58; types: a2: number
    local v1, v2
    local v3 = a1.idempotencyKey == a1.toolCallId

    if v3 then
        v3 = DateTime.now()
        v1 = v3:ToLocalTime()
        v2 = DateTime.fromUnixTimestampMillis(a1.runStartTimeMs):ToLocalTime()

        if v2.Year == v1.Year
            and v2.Month == v1.Month
            and v2.Day == v1.Day then
            return a1
        end

        local v4 = DateTime.fromUnixTimestampMillis(a2):ToLocalTime()
        local v5 = table.clone(a1)
        v5.runStartTimeMs = if v4.Year ~= v1.Year then
            v3.UnixTimestampMillis
        else
            if v4.Month ~= v1.Month then
                v3.UnixTimestampMillis
            else
                if v4.Day ~= v1.Day then v3.UnixTimestampMillis else a2

        return v5
    end

    v1 = DateTime.now().UnixTimestampMillis - (a1.attemptStartedAtMs or 0)
    v3 = false

    if v1 >= 0 then
        v3 = v1 < 82800000
    end

    if not v3 then
        v3 = not a1.isPending

        if v3 then
            v3 = false

            if a1.hasAmbiguousFailure == false then
                v3 = false

                if a1.failureKind ~= nil then
                    v3 = a1.failureKind ~= "unknown"
                end
            end
        end

        if v3 then
            v3 = table.clone(a1)
            local UnixTimestampMillis_2 = DateTime.now().UnixTimestampMillis
            v2 = UnixTimestampMillis_2 - a2
            v3.runStartTimeMs = if not (v2 >= 0) then
                UnixTimestampMillis_2
            else
                if not (v2 < 82800000) then UnixTimestampMillis_2 else a2

            return v3
        end
    end

    return a1
end

local function getRetryOffers(a1, a2) -- Line: 87
    local v1 = not a1.isPending

    if v1 then
        v1 = false

        if a1.hasAmbiguousFailure == false then
            v1 = false

            if a1.failureKind ~= nil then
                v1 = a1.failureKind ~= "unknown"
            end
        end
    end

    if v1 then
        v1 = a1.failureKind ~= "payment_required"
    end

    if v1 then
        return a2
    end

    local campaignOption = a1.selectedOption.campaignOption
    local v2 = a1.offers[campaignOption]
    local v3 = a2[campaignOption]

    if v2 ~= nil
        and v3 ~= nil
        and v3.fundingType == a1.selectedOption.paymentType
        and v3.durationDays == v2.durationDays
        and v3.priceRobux == v2.priceRobux then
        return {[campaignOption] = v3}
    end

    return nil
end

local function toRecord(a1) -- Line: 109
    local feedback
    local selectedOption = a1.selectedOption

    assert((if selectedOption.campaignOption ~= "feedback" then a1.offers.plays else a1.offers.feedback) ~= nil, "A submitted campaign must have an offer")

    local v1 = {
        sessionId = a1.sessionId,
        universeId = a1.universeId,
        toolCallId = a1.toolCallId,
        idempotencyKey = a1.idempotencyKey,
        userId = a1.userId,
        attemptStartedAtMs = a1.attemptStartedAtMs,
        hasAmbiguousFailure = a1.hasAmbiguousFailure,
        campaignOption = selectedOption.campaignOption,
        fundingType = selectedOption.paymentType,
        durationDays = feedback.durationDays,
        displayAmountRobux = feedback.priceRobux,
    }
    v1.phase = if not a1.isPending then
        if a1.hasAmbiguousFailure then
            "outcome_unknown"
        else
            if a1.failureKind == nil then
                "outcome_unknown"
            else
                if a1.failureKind ~= "unknown" then
                    if a1.failureKind ~= "payment_required" then "failed" else "payment_required"
                else
                    "outcome_unknown"
    else
        "creating"
    v1.lastErrorCode = a1.failureKind
    v1.createdAtMs = a1.runStartTimeMs
    v1.updatedAtMs = math.max(a1.runStartTimeMs, (DateTime.now()).UnixTimestampMillis)

    return v1
end

return function()
    -- Line: 140
    -- upvalues: SignalsUtils (val), HttpService (val), FFlagBuildAgentAdCampaignRefreshEligibility (val)
    -- upvalues: getRetrySelection (val), toRecord (val), FFlagBuildAdsFundedNotCreatedError (val), getRetryOffers (val)
    -- upvalues: canReplaceRejectedAttempt (val)
    local u3, u4 = SignalsUtils.createSessionScopedSignal({})
    local u8, u9 = SignalsUtils.createSessionScopedSignal({})

    local function start(a1, a2, a3, a4)
        -- Line: 145
        -- upvalues: u3 (val), HttpService (upval), u4 (val)
        -- types: a1: table, a3: number?, a4: boolean?
        local idempotencyKey, v1, v2, v3
        local v4 = u3(false)
        local v5 = v4[a1.toolCallId]
        local v6 = not a4

        if v6 then
            v6 = false

            if v5 ~= nil then
                v6 = false

                if v5.selectedOption.campaignOption == a2.campaignOption then
                    v6 = v5.selectedOption.paymentType == a2.paymentType
                end
            end
        end

        if v5 == nil then
            v1 = if v5 == nil then a1 else if not v6 then a1 else v5
            v2 = {
                isPending = true,
                universeId = v1.universeId,
                sessionId = v1.sessionId,
                toolCallId = v1.toolCallId,
            }
            v3 = {
                feedback = if v1.offers.feedback == nil then
                    nil
                else
                    table.clone(v1.offers.feedback),
                plays = if v1.offers.plays == nil then nil else table.clone(v1.offers.plays),
            }
            v2.offers = v3
            v2.runStartTimeMs = v1.runStartTimeMs
            v2.selectedOption = table.clone(a2)
            idempotencyKey = if v5 == nil then
                if v5 ~= nil then
                    HttpService:GenerateGUID(false)
                else
                    if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
            else
                if v6 then
                    v5.idempotencyKey
                else
                    if not (v5.idempotencyKey == v5.toolCallId) then
                        if v5 ~= nil then
                            HttpService:GenerateGUID(false)
                        else
                            if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
                    else
                        v5.idempotencyKey
            v2.idempotencyKey = idempotencyKey
            v2.userId = a3
            v2.attemptStartedAtMs = if a3 == nil then
                nil
            else
                if v5 == nil then
                    DateTime.now().UnixTimestampMillis
                else
                    if not v6 then
                        DateTime.now().UnixTimestampMillis
                    else
                        v5.attemptStartedAtMs

            if a3 == nil then
                v3 = nil
            else
                v3 = false

                if v5 ~= nil then
                    v3 = v6 and v5.hasAmbiguousFailure == true
                end
            end

            v2.hasAmbiguousFailure = v3
            v3 = table.clone(v4)
            v3[a1.toolCallId] = v2

            u4(v3)

            return v2
        end

        if not v5.isPending
            and v5.universeId == a1.universeId
            and v5.sessionId == a1.sessionId
            and v5.toolCallId == a1.toolCallId then
            if not v6 then
                if v5.failureKind ~= nil and v5.failureKind ~= "unknown" then
                    v1 = if v5 == nil then a1 else if not v6 then a1 else v5
                    v2 = {
                        isPending = true,
                        universeId = v1.universeId,
                        sessionId = v1.sessionId,
                        toolCallId = v1.toolCallId,
                    }
                    v3 = {
                        feedback = if v1.offers.feedback == nil then
                            nil
                        else
                            table.clone(v1.offers.feedback),
                        plays = if v1.offers.plays == nil then
                            nil
                        else
                            table.clone(v1.offers.plays),
                    }
                    v2.offers = v3
                    v2.runStartTimeMs = v1.runStartTimeMs
                    v2.selectedOption = table.clone(a2)
                    idempotencyKey = if v5 == nil then
                        if v5 ~= nil then
                            HttpService:GenerateGUID(false)
                        else
                            if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
                    else
                        if v6 then
                            v5.idempotencyKey
                        else
                            if not (v5.idempotencyKey == v5.toolCallId) then
                                if v5 ~= nil then
                                    HttpService:GenerateGUID(false)
                                else
                                    if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
                            else
                                v5.idempotencyKey
                    v2.idempotencyKey = idempotencyKey
                    v2.userId = a3
                    v2.attemptStartedAtMs = if a3 == nil then
                        nil
                    else
                        if v5 == nil then
                            DateTime.now().UnixTimestampMillis
                        else
                            if not v6 then
                                DateTime.now().UnixTimestampMillis
                            else
                                v5.attemptStartedAtMs

                    if a3 == nil then
                        v3 = nil
                    else
                        v3 = false

                        if v5 ~= nil then
                            v3 = v6 and v5.hasAmbiguousFailure == true
                        end
                    end

                    v2.hasAmbiguousFailure = v3
                    v3 = table.clone(v4)
                    v3[a1.toolCallId] = v2

                    u4(v3)

                    return v2
                end

                return nil
            end

            v1 = if v5 == nil then a1 else if not v6 then a1 else v5
            v2 = {isPending = true}
            v2.universeId = v1.universeId
            v2.sessionId = v1.sessionId
            v2.toolCallId = v1.toolCallId
            v3 = {
                feedback = if v1.offers.feedback == nil then
                    nil
                else
                    table.clone(v1.offers.feedback),
                plays = if v1.offers.plays == nil then nil else table.clone(v1.offers.plays),
            }
            v2.offers = v3
            v2.runStartTimeMs = v1.runStartTimeMs
            v2.selectedOption = table.clone(a2)
            idempotencyKey = if v5 == nil then
                if v5 ~= nil then
                    HttpService:GenerateGUID(false)
                else
                    if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
            else
                if v6 then
                    v5.idempotencyKey
                else
                    if not (v5.idempotencyKey == v5.toolCallId) then
                        if v5 ~= nil then
                            HttpService:GenerateGUID(false)
                        else
                            if a3 == nil then HttpService:GenerateGUID(false) else a1.toolCallId
                    else
                        v5.idempotencyKey
            v2.idempotencyKey = idempotencyKey
            v2.userId = a3
            v2.attemptStartedAtMs = if a3 == nil then
                nil
            else
                if v5 == nil then
                    DateTime.now().UnixTimestampMillis
                else
                    if not v6 then
                        DateTime.now().UnixTimestampMillis
                    else
                        v5.attemptStartedAtMs

            if a3 == nil then
                v3 = nil
            else
                v3 = false

                if v5 ~= nil then
                    v3 = v6 and v5.hasAmbiguousFailure == true
                end
            end

            v2.hasAmbiguousFailure = v3
            v3 = table.clone(v4)
            v3[a1.toolCallId] = v2

            u4(v3)

            return v2
        end

        return nil
    end

    local function restore(a1, a2, a3)
        -- Line: 230
        -- upvalues: u3 (val), u4 (val)
        -- types: a1: table, a2: number, a3: table
        local lastErrorCode, record, v1, v2, v3, v4
        local v5 = a3.get(a1.sessionId, a1.toolCallId)

        if not v5.isAvailable then
            return false
        end

        local v6 = (u3(false))[a1.toolCallId]

        if v6 == nil then
            record = v5.record

            if record == nil then
                return true
            end

            if record.campaignId == nil
                and record.userId == a2
                and record.universeId == a1.universeId
                and type(record.attemptStartedAtMs) == "number"
                and type(record.hasAmbiguousFailure) == "boolean" then
                if record.campaignOption ~= "feedback" and record.campaignOption ~= "plays" then
                    return false
                end

                if record.durationDays ~= nil and record.displayAmountRobux ~= nil then
                    if v6 ~= nil and v6.idempotencyKey == record.idempotencyKey then
                        return true
                    end

                    if v6 ~= nil and v6.isPending then
                        return false
                    end

                    v1 = table.clone(a1.offers)
                    v1[record.campaignOption] = {
                        campaignOption = record.campaignOption,
                        fundingType = record.fundingType,
                        durationDays = record.durationDays,
                        priceRobux = record.displayAmountRobux,
                    }
                    v2 = "unknown"

                    if not record.hasAmbiguousFailure then
                        if record.phase == "failed" or record.phase == "payment_required" then
                            lastErrorCode = record.lastErrorCode

                            if lastErrorCode == "payment_required"
                                or lastErrorCode == "ineligible"
                                or lastErrorCode == "missing_thumbnail"
                                or lastErrorCode == "invalid_offer" then
                                v2 = lastErrorCode
                            end
                        end
                    end

                    v3 = {
                        isPending = false,
                        universeId = record.universeId,
                        sessionId = record.sessionId,
                        toolCallId = record.toolCallId,
                        offers = v1,
                        runStartTimeMs = record.createdAtMs,
                        selectedOption = {
                            campaignOption = record.campaignOption,
                            paymentType = record.fundingType,
                        },
                        idempotencyKey = record.idempotencyKey,
                        failureKind = v2,
                        userId = a2,
                        attemptStartedAtMs = record.attemptStartedAtMs,
                        hasAmbiguousFailure = v2 == "unknown",
                    }
                    v4 = table.clone(u3(false))
                    v4[a1.toolCallId] = v3

                    u4(v4)

                    return true
                end
            end

            return false
        end

        if v6.userId == a2
            and v6.sessionId == a1.sessionId
            and v6.universeId == a1.universeId then
            record = v5.record

            if record == nil then
                return true
            end

            if record.campaignId == nil
                and record.userId == a2
                and record.universeId == a1.universeId
                and type(record.attemptStartedAtMs) == "number"
                and type(record.hasAmbiguousFailure) == "boolean" then
                if record.campaignOption ~= "feedback" and record.campaignOption ~= "plays" then
                    return false
                end

                if record.durationDays ~= nil and record.displayAmountRobux ~= nil then
                    if v6 ~= nil and v6.idempotencyKey == record.idempotencyKey then
                        return true
                    end

                    if v6 ~= nil and v6.isPending then
                        return false
                    end

                    v1 = table.clone(a1.offers)
                    v1[record.campaignOption] = {
                        campaignOption = record.campaignOption,
                        fundingType = record.fundingType,
                        durationDays = record.durationDays,
                        priceRobux = record.displayAmountRobux,
                    }
                    v2 = "unknown"

                    if not record.hasAmbiguousFailure then
                        if record.phase == "failed" or record.phase == "payment_required" then
                            lastErrorCode = record.lastErrorCode

                            if lastErrorCode == "payment_required"
                                or lastErrorCode == "ineligible"
                                or lastErrorCode == "missing_thumbnail"
                                or lastErrorCode == "invalid_offer" then
                                v2 = lastErrorCode
                            end
                        end
                    end

                    v3 = {
                        isPending = false,
                        universeId = record.universeId,
                        sessionId = record.sessionId,
                        toolCallId = record.toolCallId,
                        offers = v1,
                        runStartTimeMs = record.createdAtMs,
                        selectedOption = {
                            campaignOption = record.campaignOption,
                            paymentType = record.fundingType,
                        },
                        idempotencyKey = record.idempotencyKey,
                        failureKind = v2,
                        userId = a2,
                        attemptStartedAtMs = record.attemptStartedAtMs,
                        hasAmbiguousFailure = v2 == "unknown",
                    }
                    v4 = table.clone(u3(false))
                    v4[a1.toolCallId] = v3

                    u4(v4)

                    return true
                end
            end

            return false
        end

        return false
    end

    return {
        getAttempts = u3,
        getRetrySelection = getRetrySelection,
        getRetryOffers = getRetryOffers,
        canReplaceRejectedAttempt = canReplaceRejectedAttempt,
        start = start,
        finish = function(a1, a2, a3, a4) -- Line: 204; upvalues: u3 (val), u4 (val); types: a2: boolean, a4: boolean?
            local v1 = u3(false)

            if v1[a1.toolCallId] ~= a1 then
                return false
            end

            local v2 = table.clone(v1)

            if not a2 then
                local v3 = table.clone(a1)
                v3.isPending = false
                v3.failureKind = a3

                if a4 ~= nil then
                    v3.hasAmbiguousFailure = a4
                end

                v2[a1.toolCallId] = v3
            else
                v2[a1.toolCallId] = nil
            end

            u4(v2)

            return true
        end,
        restore = restore,
        startDurable = function(a1, a2, a3, a4)
            -- Line: 307
            -- upvalues: restore (val), u3 (val), FFlagBuildAgentAdCampaignRefreshEligibility (upval)
            -- upvalues: getRetrySelection (upval), start (val), toRecord (upval), u4 (val)
            -- types: a1: table, a3: number, a4: table
            local save, v1, v2, v3, v4

            if not restore(a1, a3, a4) then
                return nil
            end

            local v5 = (u3(false))[a1.toolCallId]
            local v6 = false

            if v5 ~= nil then
                v1 = false
                local hasAmbiguousFailure = v5.hasAmbiguousFailure

                if FFlagBuildAgentAdCampaignRefreshEligibility then
                    v1 = not v5.isPending

                    if v1 then
                        v1 = false

                        if v5.hasAmbiguousFailure == false then
                            v1 = false

                            if v5.failureKind ~= nil then
                                v1 = v5.failureKind ~= "unknown"
                            end
                        end
                    end

                    if v1 then
                        v1 = v5.failureKind ~= "payment_required"
                    end

                    hasAmbiguousFailure = not v1
                end

                v3 = v5.idempotencyKey == v5.toolCallId

                if not v3 then
                    v4 = DateTime.now().UnixTimestampMillis - (v5.attemptStartedAtMs or 0)
                    v3 = false

                    if v4 >= 0 then
                        v3 = v4 < 82800000
                    end

                    if not v3 then
                        v3 = not v5.isPending

                        if v3 then
                            v3 = false

                            if v5.hasAmbiguousFailure == false then
                                v3 = false

                                if v5.failureKind ~= nil then
                                    v3 = v5.failureKind ~= "unknown"
                                end
                            end
                        end

                        if not v3
                            or a1.runStartTimeMs
                                ~= getRetrySelection(v5, a1.runStartTimeMs).runStartTimeMs then
                            return nil
                        end

                        v6 = true
                    end
                end

                if hasAmbiguousFailure then
                    if v5.selectedOption.campaignOption == a2.campaignOption
                        and v5.selectedOption.paymentType == a2.paymentType then
                        if v1 then
                            v6 = true
                        end

                        v1 = start(a1, a2, a3, v6)

                        if v1 == nil then
                            return nil
                        end

                        save = a4.save

                        if not save(toRecord(v1), if v5 == nil then nil else v5.idempotencyKey) then
                            if (u3(false))[v1.toolCallId] == v1 then
                                v2 = table.clone(u3(false))
                                v2[v1.toolCallId] = v5

                                u4(v2)
                            end

                            return nil
                        end

                        if (u3(false))[v1.toolCallId] ~= v1 then
                            return nil
                        end

                        v2 = v1.idempotencyKey == v1.toolCallId

                        if not v2 then
                            v3 = DateTime.now().UnixTimestampMillis
                                - (v1.attemptStartedAtMs or 0)
                            v2 = false

                            if v3 >= 0 then
                                v2 = v3 < 82800000
                            end

                            if not v2 then
                                v2 = u3(false)

                                if v2[v1.toolCallId] == v1 then
                                    v3 = table.clone(v2)
                                    v4 = table.clone(v1)
                                    v4.isPending = false
                                    v4.failureKind = "unknown"
                                    v4.hasAmbiguousFailure = true
                                    v3[v1.toolCallId] = v4

                                    u4(v3)
                                end

                                return nil
                            end
                        end

                        return v1
                    end

                    return nil
                end

                if v1 then
                    v6 = true
                end
            end

            v1 = start(a1, a2, a3, v6)

            if v1 == nil then
                return nil
            end

            save = a4.save

            if not save(toRecord(v1), if v5 == nil then nil else v5.idempotencyKey) then
                if (u3(false))[v1.toolCallId] == v1 then
                    v2 = table.clone(u3(false))
                    v2[v1.toolCallId] = v5

                    u4(v2)
                end

                return nil
            end

            if (u3(false))[v1.toolCallId] ~= v1 then
                return nil
            end

            v2 = v1.idempotencyKey == v1.toolCallId

            if not v2 then
                v3 = DateTime.now().UnixTimestampMillis - (v1.attemptStartedAtMs or 0)
                v2 = false

                if v3 >= 0 then
                    v2 = v3 < 82800000
                end

                if not v2 then
                    v2 = u3(false)

                    if v2[v1.toolCallId] == v1 then
                        v3 = table.clone(v2)
                        v4 = table.clone(v1)
                        v4.isPending = false
                        v4.failureKind = "unknown"
                        v4.hasAmbiguousFailure = true
                        v3[v1.toolCallId] = v4

                        u4(v3)
                    end

                    return nil
                end
            end

            return v1
        end,
        finishDurable = function(a1, a2, a3)
            -- Line: 372
            -- upvalues: u3 (val), FFlagBuildAdsFundedNotCreatedError (upval), toRecord (upval), u4 (val)
            -- types: a3: table
            if (u3(false))[a1.toolCallId] ~= a1 then
                return false
            end

            local v1 = table.clone(a1)
            v1.isPending = false
            v1.failureKind = a2
            local v2 = true

            if a1.hasAmbiguousFailure ~= true then
                v2 = true

                if a2 ~= nil then
                    v2 = a2 == "unknown"
                end
            end

            v1.hasAmbiguousFailure = v2

            if FFlagBuildAdsFundedNotCreatedError and a2 == "funded_not_created" then
                v1.hasAmbiguousFailure = true
            end

            a3.save(toRecord(v1), a1.idempotencyKey)

            local hasAmbiguousFailure = v1.hasAmbiguousFailure
            local v3 = u3(false)

            if v3[a1.toolCallId] ~= a1 then
                return false
            end

            local v4 = table.clone(v3)
            local v5 = table.clone(a1)
            v5.isPending = false
            v5.failureKind = a2

            if hasAmbiguousFailure ~= nil then
                v5.hasAmbiguousFailure = hasAmbiguousFailure
            end

            v4[a1.toolCallId] = v5
            u4(v4)

            return true
        end,
        completeDurable = function(a1) -- Line: 394; upvalues: u3 (val), u4 (val)
            local v1 = (u3(false))[a1.toolCallId]

            if v1 ~= nil
                and v1.userId == a1.userId
                and v1.sessionId == a1.sessionId
                and v1.universeId == a1.universeId
                and v1.idempotencyKey == a1.idempotencyKey then
                local v2 = u3(false)

                if v2[v1.toolCallId] ~= v1 then
                    return
                end

                local v3 = table.clone(v2)
                v3[v1.toolCallId] = nil

                u4(v3)
            end
        end,
        toRecord = toRecord,
        markImpressed = function(a1, a2) -- Line: 419; upvalues: u8 (val), u9 (val); types: a1: string, a2: string
            local v1 = u8(false)

            if v1[a1] ~= nil and v1[a1][a2] then
                return false
            end

            local v2 = table.clone(v1)
            v2[a1] = (table.clone(
                v1[a1] or {}
            ))
            v2[a1][a2] = true

            u9(v2)

            return true
        end,
        reset = function() -- Line: 430; upvalues: u4 (val), u9 (val)
            u4({})
            u9({})
        end,
    }
end