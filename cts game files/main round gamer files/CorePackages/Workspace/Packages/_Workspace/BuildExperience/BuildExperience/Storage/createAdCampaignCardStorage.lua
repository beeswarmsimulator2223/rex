-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Storage.createAdCampaignCardStorage
-- Decompile time: 75.99 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local u9 = {
    creating = true,
    processing = true,
    created = true,
    active = true,
    retryable_error = true,
    outcome_unknown = true,
    payment_required = true,
    failed = true,
}

local function isNonemptyString(a1) -- Line: 95
    local v1 = false

    if type(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

local function isCount(a1) -- Line: 99
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = false

            if a1 < (1 / 0) then
                v1 = a1 % 1 == 0
            end
        end
    end

    return v1
end

local function isRecord(a1, a2, a3) -- Line: 103; upvalues: u9 (val); types: a2: string, a3: string
    local campaignId, campaignOption, campaignStatus, createdAtMs, displayAmountRobux, durationDays, idempotencyKey,
        universeId, updatedAtMs, v1
    local dispatch = 0

    while true do
        if dispatch < 47 then
            if dispatch < 23 then
                if dispatch < 11 then
                    if dispatch < 5 then
                        if dispatch < 2 then
                            if not (dispatch < 1) then
                                return false
                            end

                            dispatch = if type(a1) == "table" then 2 else 1
                        elseif dispatch < 3 then
                            v1 = false
                            dispatch = if a1.sessionId ~= a2 then 94 else 3
                        elseif dispatch < 4 then
                            v1 = false
                            dispatch = if a1.toolCallId ~= a3 then 94 else 4
                        else
                            v1 = false
                            dispatch = if type(a2) ~= "string" then 8 else 5
                        end
                    elseif dispatch < 8 then
                        if dispatch < 6 then
                            dispatch = if a2 ~= "" then 7 else 6
                        else
                            v1 = not (dispatch < 7)
                            dispatch = 8
                        end
                    elseif dispatch < 9 then
                        dispatch = if not v1 then 94 else 9
                    elseif dispatch < 10 then
                        v1 = false
                        dispatch = if type(a3) ~= "string" then 13 else 10
                    else
                        dispatch = if a3 ~= "" then 12 else 11
                    end
                elseif dispatch < 17 then
                    if dispatch < 14 then
                        if dispatch < 12 then
                            v1 = false
                            dispatch = 13
                        elseif dispatch < 13 then
                            v1 = true
                            dispatch = 13
                        else
                            dispatch = if not v1 then 94 else 14
                        end
                    elseif dispatch < 15 then
                        universeId = a1.universeId
                        v1 = false
                        dispatch = if type(universeId) ~= "number" then 20 else 15
                    elseif dispatch < 16 then
                        v1 = false
                        dispatch = if not (universeId >= 0) then 20 else 16
                    else
                        v1 = false
                        dispatch = if not (universeId < (1 / 0)) then 20 else 17
                    end
                elseif dispatch < 20 then
                    if dispatch < 18 then
                        dispatch = if universeId % 1 == 0 then 19 else 18
                    else
                        v1 = not (dispatch < 19)
                        dispatch = 20
                    end
                elseif dispatch < 21 then
                    dispatch = if not v1 then 94 else 21
                elseif dispatch < 22 then
                    v1 = false
                    dispatch = if not (0 < a1.universeId) then 94 else 22
                else
                    idempotencyKey = a1.idempotencyKey
                    v1 = false
                    dispatch = if type(idempotencyKey) ~= "string" then 26 else 23
                end
            elseif dispatch < 35 then
                if dispatch < 29 then
                    if dispatch < 26 then
                        if dispatch < 24 then
                            dispatch = if idempotencyKey ~= "" then 25 else 24
                        else
                            v1 = not (dispatch < 25)
                            dispatch = 26
                        end
                    elseif dispatch < 27 then
                        dispatch = if not v1 then 94 else 27
                    elseif dispatch < 28 then
                        dispatch = if a1.campaignOption == nil then 33 else 28
                    else
                        campaignOption = a1.campaignOption
                        v1 = false
                        dispatch = if type(campaignOption) ~= "string" then 32 else 29
                    end
                elseif dispatch < 32 then
                    if dispatch < 30 then
                        dispatch = if campaignOption ~= "" then 31 else 30
                    else
                        v1 = not (dispatch < 31)
                        dispatch = 32
                    end
                elseif dispatch < 33 then
                    dispatch = if not v1 then 94 else 33
                elseif dispatch < 34 then
                    dispatch = if a1.fundingType == "free" then 35 else 34
                else
                    v1 = false
                    dispatch = if a1.fundingType ~= "paid" then 94 else 35
                end
            elseif dispatch < 41 then
                if dispatch < 38 then
                    if dispatch < 36 then
                        dispatch = if a1.durationDays ~= nil then 37 else 36
                    elseif dispatch < 37 then
                        dispatch = if a1.displayAmountRobux == nil then 52 else 37
                    else
                        durationDays = a1.durationDays
                        v1 = false
                        dispatch = if type(durationDays) ~= "number" then 43 else 38
                    end
                elseif dispatch < 39 then
                    v1 = false
                    dispatch = if not (durationDays >= 0) then 43 else 39
                elseif dispatch < 40 then
                    v1 = false
                    dispatch = if not (durationDays < (1 / 0)) then 43 else 40
                else
                    dispatch = if durationDays % 1 == 0 then 42 else 41
                end
            elseif dispatch < 44 then
                if dispatch < 42 then
                    v1 = false
                    dispatch = 43
                elseif dispatch < 43 then
                    v1 = true
                    dispatch = 43
                else
                    dispatch = if not v1 then 94 else 44
                end
            elseif dispatch < 45 then
                v1 = false
                dispatch = if not (0 < a1.durationDays) then 94 else 45
            elseif dispatch < 46 then
                displayAmountRobux = a1.displayAmountRobux
                v1 = false
                dispatch = if type(displayAmountRobux) ~= "number" then 51 else 46
            else
                v1 = false
                dispatch = if not (displayAmountRobux >= 0) then 51 else 47
            end
        elseif dispatch < 71 then
            if dispatch < 59 then
                if dispatch < 53 then
                    if dispatch < 50 then
                        if dispatch < 48 then
                            v1 = false
                            dispatch = if not (displayAmountRobux < (1 / 0)) then 51 else 48
                        elseif dispatch < 49 then
                            dispatch = if displayAmountRobux % 1 == 0 then 50 else 49
                        else
                            v1 = false
                            dispatch = 51
                        end
                    elseif dispatch < 51 then
                        v1 = true
                        dispatch = 51
                    elseif dispatch < 52 then
                        dispatch = if not v1 then 94 else 52
                    else
                        v1 = false
                        dispatch = if type(a1.phase) ~= "string" then 94 else 53
                    end
                elseif dispatch < 56 then
                    if dispatch < 54 then
                        v1 = false
                        dispatch = if u9[a1.phase] ~= true then 94 else 54
                    else
                        dispatch = if dispatch < 55 then
                            if a1.phase == "active" then 56 else 55
                        else
                            if a1.phase ~= "created" then 61 else 56
                    end
                elseif dispatch < 57 then
                    campaignId = a1.campaignId
                    v1 = false
                    dispatch = if type(campaignId) ~= "string" then 64 else 57
                elseif dispatch < 58 then
                    dispatch = if campaignId ~= "" then 59 else 58
                else
                    v1 = false
                    dispatch = 60
                end
            elseif dispatch < 65 then
                if dispatch < 62 then
                    if dispatch < 60 then
                        v1 = true
                        dispatch = 60
                    else
                        dispatch = if dispatch < 61 then 64 else if a1.campaignId == nil then 63 else 62
                    end
                elseif dispatch < 63 then
                    v1 = false
                    dispatch = 64
                elseif dispatch < 64 then
                    v1 = true
                    dispatch = 64
                else
                    dispatch = if not v1 then 94 else 65
                end
            elseif dispatch < 68 then
                if dispatch < 66 then
                    dispatch = if a1.campaignStatus == nil then 71 else 66
                elseif dispatch < 67 then
                    campaignStatus = a1.campaignStatus
                    v1 = false
                    dispatch = if type(campaignStatus) ~= "string" then 70 else 67
                else
                    dispatch = if campaignStatus ~= "" then 69 else 68
                end
            elseif dispatch < 69 then
                v1 = false
                dispatch = 70
            elseif dispatch < 70 then
                v1 = true
                dispatch = 70
            else
                dispatch = if not v1 then 94 else 71
            end
        elseif dispatch < 83 then
            if dispatch < 77 then
                if dispatch < 74 then
                    if dispatch < 72 then
                        dispatch = if a1.lastErrorCode == nil then 75 else 72
                    elseif dispatch < 73 then
                        dispatch = if type(a1.lastErrorCode) == "string" then 75 else 73
                    else
                        v1 = false
                        dispatch = if type(a1.lastErrorCode) ~= "number" then 94 else 74
                    end
                elseif dispatch < 75 then
                    v1 = false
                    dispatch = if not ((math.abs(a1.lastErrorCode)) < (1 / 0)) then 94 else 75
                elseif dispatch < 76 then
                    dispatch = if a1.lastErrorMessage == nil then 77 else 76
                else
                    v1 = false
                    dispatch = if type(a1.lastErrorMessage) ~= "string" then 94 else 77
                end
            elseif dispatch < 80 then
                if dispatch < 78 then
                    createdAtMs = a1.createdAtMs
                    v1 = false
                    dispatch = if type(createdAtMs) ~= "number" then 83 else 78
                elseif dispatch < 79 then
                    v1 = false
                    dispatch = if not (createdAtMs >= 0) then 83 else 79
                else
                    v1 = false
                    dispatch = if not (createdAtMs < (1 / 0)) then 83 else 80
                end
            elseif dispatch < 81 then
                dispatch = if createdAtMs % 1 == 0 then 82 else 81
            else
                v1 = not (dispatch < 82)
                dispatch = 83
            end
        elseif dispatch < 89 then
            if dispatch < 86 then
                if dispatch < 84 then
                    dispatch = if not v1 then 94 else 84
                elseif dispatch < 85 then
                    updatedAtMs = a1.updatedAtMs
                    v1 = false
                    dispatch = if type(updatedAtMs) ~= "number" then 90 else 85
                else
                    v1 = false
                    dispatch = if not (updatedAtMs >= 0) then 90 else 86
                end
            elseif dispatch < 87 then
                v1 = false
                dispatch = if not (updatedAtMs < (1 / 0)) then 90 else 87
            elseif dispatch < 88 then
                dispatch = if updatedAtMs % 1 == 0 then 89 else 88
            else
                v1 = false
                dispatch = 90
            end
        elseif dispatch < 92 then
            if dispatch < 90 then
                v1 = true
                dispatch = 90
            else
                dispatch = if dispatch < 91 then
                    if not v1 then 94 else 91
                else
                    if a1.createdAtMs <= a1.updatedAtMs then 93 else 92
            end
        else
            if dispatch < 93 then
                v1 = false
            else
                if not (dispatch < 94) then
                    return v1
                end

                v1 = true
            end

            dispatch = 94
        end
    end
end

local function readRecord(a1) -- Line: 134; types: a1: table
    local v1 = table.clone(a1)

    if v1.phase == "active" then
        v1.phase = "created"
    end

    return v1
end

local function isDurableAttempt(a1) -- Line: 143; types: a1: table
    local userId = a1.userId
    local v1 = false

    if type(userId) == "number" then
        v1 = false

        if userId >= 0 then
            v1 = false

            if userId < (1 / 0) then
                v1 = userId % 1 == 0
            end
        end
    end

    if v1 then
        v1 = false

        if 0 < a1.userId then
            local attemptStartedAtMs = a1.attemptStartedAtMs
            v1 = false

            if type(attemptStartedAtMs) == "number" then
                v1 = false

                if attemptStartedAtMs >= 0 then
                    v1 = false

                    if attemptStartedAtMs < (1 / 0) then
                        v1 = attemptStartedAtMs % 1 == 0
                    end
                end
            end

            if v1 then
                v1 = false

                if type(a1.hasAmbiguousFailure) == "boolean" then
                    if a1.campaignOption == "feedback" then
                        v1 = false

                        if a1.durationDays ~= nil then
                            v1 = a1.displayAmountRobux ~= nil
                        end
                    else
                        v1 = false

                        if a1.campaignOption == "plays" then
                            v1 = false

                            if a1.durationDays ~= nil then
                                v1 = a1.displayAmountRobux ~= nil
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function sameAttempt(a1, a2) -- Line: 153; types: a1: table, a2: table
    local v1 = false

    if a1.userId == a2.userId then
        v1 = false

        if a1.universeId == a2.universeId then
            v1 = false

            if a1.idempotencyKey == a2.idempotencyKey then
                v1 = false

                if a1.campaignOption == a2.campaignOption then
                    v1 = false

                    if a1.fundingType == a2.fundingType then
                        v1 = false

                        if a1.durationDays == a2.durationDays then
                            v1 = false

                            if a1.displayAmountRobux == a2.displayAmountRobux then
                                v1 = false

                                if a1.createdAtMs == a2.createdAtMs then
                                    v1 = a1.attemptStartedAtMs == a2.attemptStartedAtMs
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function readNamespace(a1) -- Line: 165
    local adCampaignCards = a1.adCampaignCards

    if adCampaignCards == nil then
        return {sessions = {}}, nil
    end

    if type(adCampaignCards) == "table" and type(adCampaignCards.sessions) == "table" then
        return adCampaignCards, nil
    end

    return nil, "malformed_storage"
end

return function(a1)
    -- Line: 176
    -- upvalues: sameAttempt (val), readNamespace (val), isRecord (val), FFlagBuildAgentAdCampaignCard (val)
    -- upvalues: isDurableAttempt (val)
    -- types: a1: table
    local function readData() -- Line: 177; upvalues: a1 (val)
        local success, err, v1 = pcall(a1.readData)
        return success and err == true, v1
    end

    local function writeData(a1_2) -- Line: 181; upvalues: a1 (val)
        local success, err = pcall(a1.writeData, a1_2)
        return success and err == true
    end

    local u3 = nil
    local u4 = {}
    local u5 = {}
    local u6 = {}

    local function beforeUnsentPreflight(a1, a2, a3)
        -- Line: 194
        -- upvalues: u6 (val), sameAttempt (upval)
        -- types: a1: string, a2: string, a3: table?
        local v1 = if u6[a1] == nil then nil else u6[a1][a2]

        if v1 ~= nil and a3 ~= nil then
            local staged = v1.staged

            if sameAttempt(staged, a3)
                and a3.phase == staged.phase
                and a3.updatedAtMs == staged.updatedAtMs
                and a3.hasAmbiguousFailure == staged.hasAmbiguousFailure
                and a3.lastErrorCode == staged.lastErrorCode then
                return v1.previous, true
            end
        end

        return a3, false
    end

    local function load() -- Line: 211; upvalues: u3 (ref), a1 (val), readNamespace (upval)
        if u3 ~= nil then
            return u3, nil
        end

        local success, err, v1 = pcall(a1.readData)

        if not success or not (err == true) then
            return nil, "storage_unavailable"
        end

        local v2, v3 = readNamespace(v1)
        u3 = v2

        return v2, v3
    end

    local function get(a1_2, a2)
        -- Line: 224
        -- upvalues: u4 (val), u5 (val), u3 (ref), a1 (val), readNamespace (upval), isRecord (upval)
        -- upvalues: FFlagBuildAgentAdCampaignCard (upval), isDurableAttempt (upval), beforeUnsentPreflight (val)
        -- types: a1_2: string, a2: string
        local v1, v2, v3, v4, v5, v6
        local v7 = if u4[a1_2] == nil then nil else u4[a1_2][a2]

        if v7 ~= nil then
            v2 = {isAvailable = true, isPersisted = false}
            v3 = table.clone(v7)

            if v3.phase == "active" then
                v3.phase = "created"
            end

            v2.record = v3

            return v2
        end

        v2 = if u5[a1_2] == nil then nil else u5[a1_2][a2]

        if v2 ~= nil then
            v3 = {isAvailable = true, isPersisted = false}
            v4 = table.clone(v2)

            if v4.phase == "active" then
                v4.phase = "created"
            end

            v3.record = v4

            return v3
        end

        if u3 == nil then
            local err, success
            success, err, v1 = pcall(a1.readData)

            if success and err == true then
                v5, v6 = readNamespace(v1)
                u3 = v5
                v3 = v5
                v4 = v6
            else
                v3 = nil
                v4 = "storage_unavailable"
            end
        else
            v3 = u3
            v4 = nil
        end

        if v3 ~= nil then
            local v8 = false

            if type(a1_2) == "string" then
                v8 = a1_2 ~= ""
            end

            if v8 then
                v8 = false

                if type(a2) == "string" then
                    v8 = a2 ~= ""
                end

                if v8 then
                    v8 = v3.sessions[a1_2]

                    if v8 ~= nil and type(v8) ~= "table" then
                        return {isAvailable = false, isPersisted = false, errorCode = "malformed_session"}
                    end

                    local v9 = if v8 == nil then nil else v8[a2]

                    if v9 == nil then
                        v5 = false

                        if FFlagBuildAgentAdCampaignCard then
                            v6, v1 = beforeUnsentPreflight(a1_2, a2, v9)
                            v9 = v6
                            v5 = v1
                        end

                        v6 = {isAvailable = true, isPersisted = not v5}

                        if v9 == nil then
                            v1 = nil
                        else
                            v1 = table.clone(v9)

                            if v1.phase == "active" then
                                v1.phase = "created"
                            end
                        end

                        v6.record = v1

                        return v6
                    end

                    if not isRecord(v9, a1_2, a2) then
                        return {isAvailable = false, isPersisted = false, errorCode = "malformed_record"}
                    end

                    if FFlagBuildAgentAdCampaignCard
                        and v9.userId ~= nil
                        and not isDurableAttempt(v9) then
                        return {isAvailable = false, isPersisted = false, errorCode = "malformed_record"}
                    end

                    v5 = false

                    if FFlagBuildAgentAdCampaignCard then
                        v6, v1 = beforeUnsentPreflight(a1_2, a2, v9)
                        v9 = v6
                        v5 = v1
                    end

                    v6 = {isAvailable = true, isPersisted = not v5}

                    if v9 == nil then
                        v1 = nil
                    else
                        v1 = table.clone(v9)

                        if v1.phase == "active" then
                            v1.phase = "created"
                        end
                    end

                    v6.record = v1

                    return v6
                end
            end
        end

        return {isAvailable = false, isPersisted = false, errorCode = v4 or "invalid_identity"}
    end

    local function retryWrites()
        -- Line: 303
        -- upvalues: u4 (val), a1 (val), readNamespace (upval), isRecord (upval), FFlagBuildAgentAdCampaignCard (upval)
        -- upvalues: sameAttempt (upval), u5 (val), u3 (ref)
        local updatedAtMs, v1, v2, v3, v4, v5, v6, v7, v8, v9

        if next(u4) == nil then
            return true
        end

        local success, err, v10 = pcall(a1.readData)
        local v11 = success and err == true
        local v12 = v10

        if not v11 then
            return false
        end

        local v13 = readNamespace(v12)

        if v13 == nil then
            return false
        end

        local v14 = table.clone(v13)
        v14.sessions = table.clone(v13.sessions)
        v10 = {}
        local v15 = false
        local v16 = nil
        local v17 = nil

        for i, j in u4, v16, v17 do
            v1 = v14.sessions[i]

            if v1 == nil then
                v2 = if v1 == nil then {} else table.clone(v1)
                v4 = nil
                v5 = nil

                for k, n in j, v4, v5 do
                    v8 = v2[k]

                    if v8 == nil then
                        if v8 == nil then
                            v2[k] = (table.clone(n))
                            v15 = true
                        elseif v8.universeId ~= n.universeId then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][k] = true
                        else
                            updatedAtMs = v8.updatedAtMs

                            if n.updatedAtMs < updatedAtMs then
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][k] = true
                            elseif v8.campaignId == nil then
                                if not FFlagBuildAgentAdCampaignCard
                                    or n.userId == nil
                                    or sameAttempt(v8, n) then
                                    v2[k] = (table.clone(n))
                                    v15 = true
                                else
                                    v9 = v10[i] or {}
                                    v10[i] = v9
                                    v10[i][k] = true
                                end
                            elseif v8.campaignId ~= n.campaignId then
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][k] = true
                            elseif not FFlagBuildAgentAdCampaignCard
                                or n.userId == nil
                                or sameAttempt(v8, n) then
                                v2[k] = (table.clone(n))
                                v15 = true
                            else
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][k] = true
                            end
                        end
                    elseif not isRecord(v8, i, k) then
                        v9 = v10[i] or {}
                        v10[i] = v9
                        v10[i][k] = true
                    elseif v8 == nil then
                        v2[k] = (table.clone(n))
                        v15 = true
                    elseif v8.universeId ~= n.universeId then
                        v9 = v10[i] or {}
                        v10[i] = v9
                        v10[i][k] = true
                    else
                        updatedAtMs = v8.updatedAtMs

                        if n.updatedAtMs < updatedAtMs then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][k] = true
                        elseif v8.campaignId == nil then
                            if not FFlagBuildAgentAdCampaignCard
                                or n.userId == nil
                                or sameAttempt(v8, n) then
                                v2[k] = (table.clone(n))
                                v15 = true
                            else
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][k] = true
                            end
                        elseif v8.campaignId ~= n.campaignId then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][k] = true
                        elseif not FFlagBuildAgentAdCampaignCard
                            or n.userId == nil
                            or sameAttempt(v8, n) then
                            v2[k] = (table.clone(n))
                            v15 = true
                        else
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][k] = true
                        end
                    end
                end

                v14.sessions[i] = v2
            elseif type(v1) == "table" then
                v2 = if v1 == nil then {} else table.clone(v1)
                v4 = nil
                v5 = nil

                for m, i5 in j, v4, v5 do
                    v8 = v2[m]

                    if v8 == nil then
                        if v8 == nil then
                            v2[m] = (table.clone(i5))
                            v15 = true
                        elseif v8.universeId ~= i5.universeId then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][m] = true
                        else
                            updatedAtMs = v8.updatedAtMs

                            if i5.updatedAtMs < updatedAtMs then
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][m] = true
                            elseif v8.campaignId == nil then
                                if not FFlagBuildAgentAdCampaignCard
                                    or i5.userId == nil
                                    or sameAttempt(v8, i5) then
                                    v2[m] = (table.clone(i5))
                                    v15 = true
                                else
                                    v9 = v10[i] or {}
                                    v10[i] = v9
                                    v10[i][m] = true
                                end
                            elseif v8.campaignId ~= i5.campaignId then
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][m] = true
                            elseif not FFlagBuildAgentAdCampaignCard
                                or i5.userId == nil
                                or sameAttempt(v8, i5) then
                                v2[m] = (table.clone(i5))
                                v15 = true
                            else
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][m] = true
                            end
                        end
                    elseif not isRecord(v8, i, m) then
                        v9 = v10[i] or {}
                        v10[i] = v9
                        v10[i][m] = true
                    elseif v8 == nil then
                        v2[m] = (table.clone(i5))
                        v15 = true
                    elseif v8.universeId ~= i5.universeId then
                        v9 = v10[i] or {}
                        v10[i] = v9
                        v10[i][m] = true
                    else
                        updatedAtMs = v8.updatedAtMs

                        if i5.updatedAtMs < updatedAtMs then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][m] = true
                        elseif v8.campaignId == nil then
                            if not FFlagBuildAgentAdCampaignCard
                                or i5.userId == nil
                                or sameAttempt(v8, i5) then
                                v2[m] = (table.clone(i5))
                                v15 = true
                            else
                                v9 = v10[i] or {}
                                v10[i] = v9
                                v10[i][m] = true
                            end
                        elseif v8.campaignId ~= i5.campaignId then
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][m] = true
                        elseif not FFlagBuildAgentAdCampaignCard
                            or i5.userId == nil
                            or sameAttempt(v8, i5) then
                            v2[m] = (table.clone(i5))
                            v15 = true
                        else
                            v9 = v10[i] or {}
                            v10[i] = v9
                            v10[i][m] = true
                        end
                    end
                end

                v14.sessions[i] = v2
            else
                v10[i] = {}

                for i6 in j do
                    v10[i][i6] = true
                end
            end
        end

        v16 = nil
        v17 = nil

        for i7, i8 in v10, v16, v17 do
            v2 = nil
            v3 = nil

            for i9 in i8, v2, v3 do
                v6 = u5[i7] or {}
                v6[i9] = (table.clone(u4[i7][i9]))
                u5[i7] = v6
                v7 = u4[i7]
                v7[i9] = nil
            end

            if next(u4[i7]) == nil then
                u4[i7] = nil
            end
        end

        if not v15 then
            return next(v10) == nil
        end

        local v18 = table.clone(v12)
        v18.adCampaignCards = v14
        local success_2, err_2 = pcall(a1.writeData, v18)

        if not success_2 or not (err_2 == true) then
            return false
        end

        u3 = v14
        table.clear(u4)

        return next(v10) == nil
    end

    local function retain(a1)
        -- Line: 382
        -- upvalues: isRecord (upval), u4 (val), retryWrites (val)
        -- types: a1: table
        if not isRecord(a1, a1.sessionId, a1.toolCallId) then
            return false, false
        end

        local v1 = u4[a1.sessionId] or {}
        v1[a1.toolCallId] = (table.clone(a1))
        u4[a1.sessionId] = v1

        return retryWrites(), true
    end

    return {
        get = get,
        list = function(a1_2)
            -- Line: 262
            -- upvalues: u3 (ref), a1 (val), readNamespace (upval), u5 (val), u4 (val), isRecord (upval)
            -- upvalues: FFlagBuildAgentAdCampaignCard (upval), isDurableAttempt (upval), beforeUnsentPreflight (val)
            -- types: a1_2: string
            local v1, v2, v3, v4, v5
            local v6 = false

            if type(a1_2) == "string" then
                v6 = a1_2 ~= ""
            end

            if not v6 then
                return {isAvailable = false, errorCode = "invalid_identity", records = {}}
            end

            if u3 == nil then
                local err, success
                success, err, v5 = pcall(a1.readData)

                if success and err == true then
                    local v7
                    v4, v7 = readNamespace(v5)
                    u3 = v4
                    v6 = v4
                    v3 = v7
                else
                    v6 = nil
                    v3 = "storage_unavailable"
                end
            else
                v6 = u3
                v3 = nil
            end

            local v8 = if v6 == nil then nil else v6.sessions[a1_2]

            if v8 ~= nil and type(v8) ~= "table" then
                v3 = "malformed_session"
                v8 = nil
            end

            local v9 = if v8 == nil then {} else table.clone(v8)

            for i, j in u5[a1_2] or {} do
                v9[i] = j
            end

            for k, n in u4[a1_2] or {} do
                v9[k] = n
            end

            v4 = {}
            v5 = nil
            local v10 = nil
            local v11 = a1_2

            for m, i5 in v9, v5, v10 do
                if isRecord(i5, v11, m) then
                    if not FFlagBuildAgentAdCampaignCard or i5.userId == nil or isDurableAttempt(i5) then
                        v1 = i5

                        if FFlagBuildAgentAdCampaignCard then
                            v1 = beforeUnsentPreflight(v11, m, i5)
                        end

                        if v1 ~= nil then
                            v2 = table.clone(v1)

                            if v2.phase == "active" then
                                v2.phase = "created"
                            end

                            table.insert(v4, v2)
                        end
                    end
                end
            end

            table.sort(
                v4,
                function(a1, a2) -- Line: 294; types: a1: table, a2: table
                    if a1.createdAtMs ~= a2.createdAtMs then
                        return a1.createdAtMs < a2.createdAtMs
                    end

                    return a1.toolCallId < a2.toolCallId
                end
            )

            return {isAvailable = v3 == nil, records = v4, errorCode = v3}
        end,
        confirm = function(a1)
            -- Line: 393
            -- upvalues: isRecord (upval), get (val), FFlagBuildAgentAdCampaignCard (upval), isDurableAttempt (upval)
            -- upvalues: retain (val), sameAttempt (upval), retryWrites (val)
            -- types: a1: table
            if isRecord(a1, a1.sessionId, a1.toolCallId) and a1.phase == "created" then
                local v1 = get(a1.sessionId, a1.toolCallId)
                local record = v1.record

                if FFlagBuildAgentAdCampaignCard and a1.userId ~= nil then
                    if not isDurableAttempt(a1) then
                        return false, false
                    end

                    if record == nil and not v1.isAvailable then
                        return retain(a1)
                    end

                    if record ~= nil and sameAttempt(record, a1) then
                        if record ~= nil and record.campaignId ~= nil then
                            if record.campaignId == a1.campaignId then
                                return retryWrites()
                                    and get(a1.sessionId, a1.toolCallId).isPersisted, false
                            end

                            return false, false
                        end

                        return retain(a1)
                    end

                    return false, false
                end

                if record ~= nil and record.campaignId ~= nil then
                    if record.campaignId == a1.campaignId then
                        return retryWrites()
                            and get(a1.sessionId, a1.toolCallId).isPersisted, false
                    end

                    return false, false
                end

                return retain(a1)
            end

            return false, false
        end,
        saveAttempt = function(a1_2, a2)
            -- Line: 424
            -- upvalues: isRecord (upval), isDurableAttempt (upval), get (val), a1 (val), readNamespace (upval)
            -- upvalues: beforeUnsentPreflight (val), sameAttempt (upval), u3 (ref), u6 (val)
            -- types: a1_2: table, a2: string?
            if isRecord(a1_2, a1_2.sessionId, a1_2.toolCallId)
                and isDurableAttempt(a1_2)
                and a1_2.campaignId == nil then
                local err_2, success_2, toolCallId, v1, v2, v3, v4, v5, v6
                local v7 = get(a1_2.sessionId, a1_2.toolCallId)

                if v7.record ~= nil and v7.record.campaignId ~= nil then
                    return false
                end

                local success, err, v8 = pcall(a1.readData)
                local v9 = success and err == true
                local v10 = v8

                if (if not v9 then nil else readNamespace(v10)) == nil then
                    return false
                end

                local v11 = v4.sessions[a1_2.sessionId]

                if v11 ~= nil and type(v11) ~= "table" then
                    return false
                end

                v8 = if v11 == nil then nil else v11[a1_2.toolCallId]

                if v8 == nil then
                    v8 = beforeUnsentPreflight(a1_2.sessionId, a1_2.toolCallId, v8)

                    if v8 ~= nil then
                        if v8.idempotencyKey ~= a1_2.idempotencyKey then
                            if v8.idempotencyKey == a2 and not v8.hasAmbiguousFailure then
                                if v8.phase ~= "failed" then
                                    if v8.phase ~= "payment_required" then
                                        return false
                                    end
                                end

                                v1 = a1_2
                                v5 = table.clone(v4)
                                v5.sessions = table.clone(v4.sessions)
                                v6 = table.clone(
                                    v11 or {}
                                )
                                v6[v1.toolCallId] = (table.clone(v1))
                                v5.sessions[v1.sessionId] = v6
                                v2 = table.clone(v10)
                                v2.adCampaignCards = v5
                                u3 = nil
                                success_2, err_2 = pcall(a1.writeData, v2)
                                v3 = success_2 and err_2 == true

                                if v3 then
                                    if u6[v1.sessionId] ~= nil then
                                        v3 = u6[v1.sessionId]
                                        v3[v1.toolCallId] = nil
                                    end

                                    u3 = v5

                                    return true
                                end

                                if v1.phase == "creating" then
                                    v3 = u6[v1.sessionId] or {}
                                    toolCallId = v1.toolCallId
                                    v3[toolCallId] = {
                                        staged = table.clone(v1),
                                        previous = if v8 == nil then nil else table.clone(v8),
                                    }
                                    u6[v1.sessionId] = v3
                                end

                                return false
                            end

                            return false
                        end

                        v5 = false

                        if a1_2.idempotencyKey == a1_2.toolCallId then
                            v5 = false

                            if a2 == v8.idempotencyKey then
                                v5 = not v8.hasAmbiguousFailure

                                if v5 then
                                    if v8.phase == "failed" then
                                        v5 = a1_2.phase == "creating"
                                    else
                                        v5 = false

                                        if v8.phase == "payment_required" then
                                            v5 = a1_2.phase == "creating"
                                        end
                                    end
                                end
                            end
                        end

                        if not sameAttempt(v8, a1_2) and not v5 then
                            return false
                        end

                        if v8.hasAmbiguousFailure then
                            if not a1_2.hasAmbiguousFailure then
                                return false
                            end
                        end

                        v1 = a1_2
                        v5 = table.clone(v4)
                        v5.sessions = table.clone(v4.sessions)
                        v6 = table.clone(
                            v11 or {}
                        )
                        v6[v1.toolCallId] = (table.clone(v1))
                        v5.sessions[v1.sessionId] = v6
                        v2 = table.clone(v10)
                        v2.adCampaignCards = v5
                        u3 = nil
                        success_2, err_2 = pcall(a1.writeData, v2)
                        v3 = success_2 and err_2 == true

                        if v3 then
                            if u6[v1.sessionId] ~= nil then
                                v3 = u6[v1.sessionId]
                                v3[v1.toolCallId] = nil
                            end

                            u3 = v5

                            return true
                        end

                        if v1.phase == "creating" then
                            v3 = u6[v1.sessionId] or {}
                            toolCallId = v1.toolCallId
                            v3[toolCallId] = {
                                staged = table.clone(v1),
                                previous = if v8 == nil then nil else table.clone(v8),
                            }
                            u6[v1.sessionId] = v3
                        end

                        return false
                    end

                    if a2 ~= nil then
                        if a2 ~= a1_2.idempotencyKey then
                            return false
                        end
                    end

                    v1 = a1_2
                    v5 = table.clone(v4)
                    v5.sessions = table.clone(v4.sessions)
                    v6 = table.clone(
                        v11 or {}
                    )
                    v6[v1.toolCallId] = (table.clone(v1))
                    v5.sessions[v1.sessionId] = v6
                    v2 = table.clone(v10)
                    v2.adCampaignCards = v5
                    u3 = nil
                    success_2, err_2 = pcall(a1.writeData, v2)
                    v3 = success_2 and err_2 == true

                    if not v3 then
                        if v1.phase == "creating" then
                            v3 = u6[v1.sessionId] or {}
                            toolCallId = v1.toolCallId
                            v3[toolCallId] = {
                                staged = table.clone(v1),
                                previous = if v8 == nil then nil else table.clone(v8),
                            }
                            u6[v1.sessionId] = v3
                        end

                        return false
                    end

                    if u6[v1.sessionId] ~= nil then
                        v3 = u6[v1.sessionId]
                        v3[v1.toolCallId] = nil
                    end

                    u3 = v5

                    return true
                end

                if isRecord(v8, a1_2.sessionId, a1_2.toolCallId)
                    and isDurableAttempt(v8)
                    and v8.campaignId == nil
                    and v8.userId == a1_2.userId
                    and v8.universeId == a1_2.universeId then
                    v8 = beforeUnsentPreflight(a1_2.sessionId, a1_2.toolCallId, v8)

                    if v8 == nil then
                        if a2 ~= nil then
                            if a2 ~= a1_2.idempotencyKey then
                                return false
                            end
                        end

                        v1 = a1_2
                        v5 = table.clone(v4)
                        v5.sessions = table.clone(v4.sessions)
                        v6 = table.clone(
                            v11 or {}
                        )
                        v6[v1.toolCallId] = (table.clone(v1))
                        v5.sessions[v1.sessionId] = v6
                        v2 = table.clone(v10)
                        v2.adCampaignCards = v5
                        u3 = nil
                        success_2, err_2 = pcall(a1.writeData, v2)
                        v3 = success_2 and err_2 == true

                        if not v3 then
                            if v1.phase == "creating" then
                                v3 = u6[v1.sessionId] or {}
                                toolCallId = v1.toolCallId
                                v3[toolCallId] = {
                                    staged = table.clone(v1),
                                    previous = if v8 == nil then nil else table.clone(v8),
                                }
                                u6[v1.sessionId] = v3
                            end

                            return false
                        end

                        if u6[v1.sessionId] ~= nil then
                            v3 = u6[v1.sessionId]
                            v3[v1.toolCallId] = nil
                        end

                        u3 = v5

                        return true
                    end

                    if v8.idempotencyKey ~= a1_2.idempotencyKey then
                        if v8.idempotencyKey == a2 and not v8.hasAmbiguousFailure then
                            if v8.phase ~= "failed" then
                                if v8.phase ~= "payment_required" then
                                    return false
                                end
                            end

                            v1 = a1_2
                            v5 = table.clone(v4)
                            v5.sessions = table.clone(v4.sessions)
                            v6 = table.clone(
                                v11 or {}
                            )
                            v6[v1.toolCallId] = (table.clone(v1))
                            v5.sessions[v1.sessionId] = v6
                            v2 = table.clone(v10)
                            v2.adCampaignCards = v5
                            u3 = nil
                            success_2, err_2 = pcall(a1.writeData, v2)
                            v3 = success_2 and err_2 == true

                            if v3 then
                                if u6[v1.sessionId] ~= nil then
                                    v3 = u6[v1.sessionId]
                                    v3[v1.toolCallId] = nil
                                end

                                u3 = v5

                                return true
                            end

                            if v1.phase == "creating" then
                                v3 = u6[v1.sessionId] or {}
                                toolCallId = v1.toolCallId
                                v3[toolCallId] = {
                                    staged = table.clone(v1),
                                    previous = if v8 == nil then nil else table.clone(v8),
                                }
                                u6[v1.sessionId] = v3
                            end

                            return false
                        end

                        return false
                    end

                    v5 = false

                    if a1_2.idempotencyKey == a1_2.toolCallId then
                        v5 = false

                        if a2 == v8.idempotencyKey then
                            v5 = not v8.hasAmbiguousFailure

                            if v5 then
                                if v8.phase == "failed" then
                                    v5 = a1_2.phase == "creating"
                                else
                                    v5 = false

                                    if v8.phase == "payment_required" then
                                        v5 = a1_2.phase == "creating"
                                    end
                                end
                            end
                        end
                    end

                    if not sameAttempt(v8, a1_2) and not v5 then
                        return false
                    end

                    if v8.hasAmbiguousFailure then
                        if not a1_2.hasAmbiguousFailure then
                            return false
                        end
                    end

                    v1 = a1_2
                    v5 = table.clone(v4)
                    v5.sessions = table.clone(v4.sessions)
                    v6 = table.clone(
                        v11 or {}
                    )
                    v6[v1.toolCallId] = (table.clone(v1))
                    v5.sessions[v1.sessionId] = v6
                    v2 = table.clone(v10)
                    v2.adCampaignCards = v5
                    u3 = nil
                    success_2, err_2 = pcall(a1.writeData, v2)
                    v3 = success_2 and err_2 == true

                    if v3 then
                        if u6[v1.sessionId] ~= nil then
                            v3 = u6[v1.sessionId]
                            v3[v1.toolCallId] = nil
                        end

                        u3 = v5

                        return true
                    end

                    if v1.phase == "creating" then
                        v3 = u6[v1.sessionId] or {}
                        toolCallId = v1.toolCallId
                        v3[toolCallId] = {
                            staged = table.clone(v1),
                            previous = if v8 == nil then nil else table.clone(v8),
                        }
                        u6[v1.sessionId] = v3
                    end

                    return false
                end

                return false
            end

            return false
        end,
        hasPendingWrites = function() -- Line: 585; upvalues: u4 (val)
            return next(u4) ~= nil
        end,
        retryWrites = retryWrites,
        prune = function(a1_2)
            -- Line: 511
            -- upvalues: u4 (val), a1 (val), readNamespace (upval), isRecord (upval), u3 (ref)
            -- types: a1_2: table
            if next(u4) == nil then
                local nowMs = a1_2.nowMs
                local v1 = false

                if type(nowMs) == "number" then
                    v1 = false

                    if nowMs >= 0 then
                        v1 = false

                        if nowMs < (1 / 0) then
                            v1 = nowMs % 1 == 0
                        end
                    end
                end

                if v1 then
                    local retentionMs = a1_2.retentionMs
                    v1 = false

                    if type(retentionMs) == "number" then
                        v1 = false

                        if retentionMs >= 0 then
                            v1 = false

                            if retentionMs < (1 / 0) then
                                v1 = retentionMs % 1 == 0
                            end
                        end
                    end

                    if v1 then
                        local maxRecords = a1_2.maxRecords
                        v1 = false

                        if type(maxRecords) == "number" then
                            v1 = false

                            if maxRecords >= 0 then
                                v1 = false

                                if maxRecords < (1 / 0) then
                                    v1 = maxRecords % 1 == 0
                                end
                            end
                        end

                        if v1 then
                            local v2, v3, v4, v5
                            local success, err, v6 = pcall(a1.readData)
                            v1 = success and err == true
                            local v7 = v6

                            if not v1 then
                                return false, false
                            end

                            local v8 = readNamespace(v7)

                            if v8 == nil then
                                return false, false
                            end

                            local v9 = {}
                            v6 = 0
                            local v10 = nil
                            local v11 = nil
                            local v12 = a1_2

                            for i, j in v8.sessions, v10, v11 do
                                if type(j) == "table" then
                                    v2 = v12.loadedToolCallIdsBySession[i]
                                    v3 = nil
                                    v4 = nil

                                    for k, n in j, v3, v4 do
                                        if isRecord(n, i, k) and n.universeId == v12.universeId then
                                            v6 = v6 + 1
                                            v5 = false

                                            if n.campaignId ~= nil then
                                                v5 = false

                                                if v12.settledCampaignIds[n.campaignId] == true then
                                                    v5 = false

                                                    if v2 ~= nil then
                                                        v5 = not v2[k]
                                                    end
                                                end
                                            end

                                            if v12.retentionMs < v12.nowMs - n.updatedAtMs
                                                and v5 then
                                                table.insert(v9, n)
                                            end
                                        end
                                    end
                                end
                            end

                            if not (v6 <= v12.maxRecords) and #v9 ~= 0 then
                                local v13
                                table.sort(
                                    v9,
                                    function(a1, a2) -- Line: 554; types: a1: table, a2: table
                                        if a1.updatedAtMs ~= a2.updatedAtMs then
                                            return a1.updatedAtMs < a2.updatedAtMs
                                        end

                                        if a1.sessionId ~= a2.sessionId then
                                            return a1.sessionId < a2.sessionId
                                        end

                                        return a1.toolCallId < a2.toolCallId
                                    end
                                )

                                local v14 = table.clone(v8)
                                v14.sessions = table.clone(v8.sessions)
                                v2 = v6 - v12.maxRecords

                                for m = 1, (math.min(v2, #v9)) do
                                    v13 = v9[m]
                                    v2 = table.clone(v14.sessions[v13.sessionId])
                                    v2[v13.toolCallId] = nil
                                    v14.sessions[v13.sessionId] = v2
                                end

                                v10 = table.clone(v7)
                                v10.adCampaignCards = v14
                                local success_2, err_2 = pcall(a1.writeData, v10)

                                if not success_2 or not (err_2 == true) then
                                    return false, false
                                end

                                u3 = v14

                                return true, true
                            end

                            return true, false
                        end
                    end
                end
            end

            return false, false
        end,
        reset = function() -- Line: 590; upvalues: u3 (ref), u4 (val), u5 (val), u6 (val)
            u3 = nil
            table.clear(u4)
            table.clear(u5)
            table.clear(u6)
        end,
    }
end