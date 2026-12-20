-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleDerived
-- Decompile time: 5.96 ms

local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local QualityRating = VoiceDebugRoleConstants.QualityRating
local CandidatePath = VoiceDebugRoleConstants.CandidatePath
local u18 = {incomingLossPercent = true, outgoingLossPercent = true}

local function severityForQuality(a1, a2)
    -- Line: 27
    -- upvalues: u18 (val), VoiceDebugRoleConstants (val), VoiceDebugFieldMeta (val)
    -- types: a1: string, a2: number?
    if u18[a1] and type(a2) == "number" and VoiceDebugRoleConstants.POOR_LOSS_PERCENT <= a2 then
        return "error"
    end

    return VoiceDebugFieldMeta.getFieldSeverity(a1, a2)
end

return {
    rateConnectionQuality = function(a1)
        -- Line: 34
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleConstants (val), u18 (val)
        -- upvalues: VoiceDebugFieldMeta (val), QualityRating (val)
        -- types: a1: table
        local v1, v2

        if not ShouldShowVoiceDebugRoleViews() then
            return nil
        end

        local v3 = {
            rttMs = a1.rttMs,
            incomingLossPercent = a1.incomingLossPercent,
            incomingJitterMs = a1.incomingJitterMs,
            outgoingLossPercent = a1.outgoingLossPercent,
            outgoingJitterMs = a1.outgoingJitterMs,
        }
        local v4 = false
        local v5 = false
        local v6 = nil
        local v7 = nil

        for i, j in VoiceDebugRoleConstants.QUALITY_FIELD_KEYS, v6, v7 do
            v1 = v3[j]

            if (if not u18[j] then
                VoiceDebugFieldMeta.getFieldSeverity(j, v1)
            else
                if type(v1) ~= "number" then
                    VoiceDebugFieldMeta.getFieldSeverity(j, v1)
                else
                    if not (VoiceDebugRoleConstants.POOR_LOSS_PERCENT <= v1) then
                        VoiceDebugFieldMeta.getFieldSeverity(j, v1)
                    else
                        "error")
                == "error" then
                return QualityRating.Poor
            end

            if v2 == "warn" then
                v5 = true
            end

            if v2 ~= nil then
                v4 = true
            end
        end

        if v5 then
            return QualityRating.Fair
        end

        if v4 then
            return QualityRating.Good
        end

        return nil
    end,
    connectionStateFromIce = function(a1, a2)
        -- Line: 67
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleConstants (val)
        -- types: a1: string?, a2: string?
        local v1, v2

        if not ShouldShowVoiceDebugRoleViews() then
            return nil
        end

        local v3 = nil
        local v4 = {a1, a2}
        local v5 = nil
        local v6 = nil

        for i, j in v4, v5, v6 do
            v1 = j and VoiceDebugRoleConstants.ICE_CONNECTION_STATE_MAPPING[j]

            if v1 then
                if v3 == nil then
                    v3 = v1
                else
                    v2 = VoiceDebugRoleConstants.CONNECTION_STATE_RANK[v1]

                    if VoiceDebugRoleConstants.CONNECTION_STATE_RANK[v3] < v2 then
                        v3 = v1
                    end
                end
            end
        end

        return v3
    end,
    candidatePathFromPair = function(a1, a2)
        -- Line: 86
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleConstants (val), CandidatePath (val)
        -- types: a1: string?, a2: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return nil
        end

        local v1 = false

        if a1 ~= nil then
            v1 = a1 ~= ""
        end

        local v2 = false

        if a2 ~= nil then
            v2 = a2 ~= ""
        end

        if not v1 and not v2 then
            return nil
        end

        if a1 ~= VoiceDebugRoleConstants.RELAY_CANDIDATE_TYPE
            and a2 ~= VoiceDebugRoleConstants.RELAY_CANDIDATE_TYPE then
            if v1 and v2 then
                return CandidatePath.Direct
            end

            return nil
        end

        return CandidatePath.Relayed
    end,
    summarizeOperations = function(a1, a2, a3)
        -- Line: 109
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugRoleConstants (val)
        -- types: a1: table, a2: string, a3: number?
        local timestampSeconds, timestampSeconds_2

        if not ShouldShowVoiceDebugRoleViews() then
            return {count = 0, perMinute = 0}
        end

        local v1 = nil
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local v5, v6, v7 = a3, a1, a2

        for i, j in a1, v3, v4 do
            timestampSeconds_2 = j.timestampSeconds

            if type(timestampSeconds_2) == "number" then
                if v1 == nil or v1 < timestampSeconds_2 then
                    v1 = timestampSeconds_2
                end

                if v2 == nil or timestampSeconds_2 < v2 then
                    v2 = timestampSeconds_2
                end
            end
        end

        local v8 = v5 or v1
        v3 = 0
        v4 = 0

        for k, n in v6 do
            if n.operationType == v7 then
                v3 = v3 + 1
                timestampSeconds = n.timestampSeconds

                if v8 ~= nil
                    and type(timestampSeconds) == "number"
                    and v8 - VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS <= timestampSeconds then
                    v4 = v4 + 1
                end
            end
        end

        local OPERATION_RATE_WINDOW_SECONDS = VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS

        if v8 ~= nil and v2 ~= nil then
            OPERATION_RATE_WINDOW_SECONDS = math.clamp(v8 - v2, VoiceDebugRoleConstants.SECONDS_PER_MINUTE, VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS)
        end

        return {
            count = v3,
            perMinute = v4 / (OPERATION_RATE_WINDOW_SECONDS / VoiceDebugRoleConstants.SECONDS_PER_MINUTE),
        }
    end,
}