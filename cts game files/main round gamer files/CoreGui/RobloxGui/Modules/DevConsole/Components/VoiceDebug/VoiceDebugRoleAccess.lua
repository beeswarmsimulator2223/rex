-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleAccess
-- Decompile time: 3.57 ms

local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstants.EventName
local OperationType = VoiceDebugRoleConstants.OperationType
local v1 = {[VoiceDebugViewerRole.Player] = true, [VoiceDebugViewerRole.Creator] = true}
local v2 = {[VoiceDebugViewerRole.Creator] = true}
local u26 = {
    rttMs = v2,
    incomingStreams = v2,
    outgoingStreams = v2,
    incomingJitterMs = v2,
    outgoingJitterMs = v2,
    incomingPackets = v2,
    outgoingPackets = v2,
    incomingPacketsLost = v2,
    outgoingPacketsLost = v2,
    incomingPacketsDiscarded = v2,
    outgoingPacketsDiscarded = v2,
    jitterBufferDelayMs = v2,
    incomingBitrateKbps = v2,
    outgoingBitrateKbps = v2,
    outgoingCodec = v2,
    incomingLossPercent = v2,
    outgoingLossPercent = v2,
}
local u27 = {
    [EventName.VoiceSetupFailed] = v1,
    [EventName.ReJoinedVoice] = v1,
    [EventName.ReJoinedVoiceV2] = v1,
    [EventName.ClientRetryJoin] = v1,
    [EventName.ClientRetryJoinWithConfig] = v1,
    [EventName.JoinedVoice] = v2,
    [EventName.JoinedVoiceV2] = v2,
    [EventName.VoiceChatSubscriptionInitialBatchEmpty] = v2,
    [EventName.VoiceMigration] = v2,
    [EventName.ACSCleanup] = v2,
    [EventName.VoiceChatPlayerMuteStatusChangedEvent] = v2,
    [EventName.VoiceChatPlayerMuteStateChangedClientToServer] = v2,
    [EventName.VoiceChatPlayerMuteStateChangedServerToClient] = v2,
}
local u41 = {
    [OperationType.ClientJoinOperation] = v1,
    [OperationType.ClientLeaveOperation] = v1,
    [OperationType.ClientMuteUnmuteOperation] = v1,
    [OperationType.ClientPeerLocalMuteUnmuteOperation] = v1,
    [OperationType.ConnectOperation] = v2,
}
local u47 = {
    [OperationType.ClientLeaveOperation] = v2,
    [OperationType.ClientCullingOperation] = v2,
}
local u50 = {OperationType.ClientLeaveOperation, OperationType.ClientCullingOperation}

local function allows(a1, a2, a3) -- Line: 71; types: a1: table, a2: string?, a3: string?
    if a2 ~= nil and a3 ~= nil then
        local v1 = a1[a3]
        local v2 = false

        if v1 ~= nil then
            v2 = v1[a2] == true
        end

        return v2
    end

    return false
end

return {
    getStatFields = function() -- Line: 120; upvalues: ShouldShowVoiceDebugRoleViews (val), u26 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u26
    end,
    getEventNames = function() -- Line: 127; upvalues: ShouldShowVoiceDebugRoleViews (val), u27 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u27
    end,
    getOperationTypes = function() -- Line: 134; upvalues: ShouldShowVoiceDebugRoleViews (val), u41 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u41
    end,
    getSummarizedOperationTypes = function() -- Line: 141; upvalues: ShouldShowVoiceDebugRoleViews (val), u47 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u47
    end,
    getSummarizedOperationOrder = function() -- Line: 148; upvalues: ShouldShowVoiceDebugRoleViews (val), u50 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u50
    end,
    canSeeStat = function(a1, a2)
        -- Line: 79
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), u26 (val)
        -- types: a1: string?, a2: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        if a1 ~= nil and a2 ~= nil then
            local v1 = u26[a2]
            local v2 = false

            if v1 ~= nil then
                v2 = v1[a1] == true
            end

            return v2
        end

        return false
    end,
    canSeeEvent = function(a1, a2)
        -- Line: 86
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), u27 (val)
        -- types: a1: string?, a2: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        if a1 ~= nil and a2 ~= nil then
            local v1 = u27[a2]
            local v2 = false

            if v1 ~= nil then
                v2 = v1[a1] == true
            end

            return v2
        end

        return false
    end,
    canSeeOperation = function(a1, a2)
        -- Line: 93
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), u41 (val)
        -- types: a1: string?, a2: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        if a1 ~= nil and a2 ~= nil then
            local v1 = u41[a2]
            local v2 = false

            if v1 ~= nil then
                v2 = v1[a1] == true
            end

            return v2
        end

        return false
    end,
    canSeeOperationSummary = function(a1, a2)
        -- Line: 100
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), u47 (val)
        -- types: a1: string?, a2: string?
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        if a1 ~= nil and a2 ~= nil then
            local v1 = u47[a2]
            local v2 = false

            if v1 ~= nil then
                v2 = v1[a1] == true
            end

            return v2
        end

        return false
    end,
    filterStatKeys = function(a1, a2)
        -- Line: 107
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), u26 (val)
        -- types: a1: string?, a2: table
        local v1, v2

        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        local v3 = {}
        local v4 = nil
        local v5 = nil
        local v6 = a1

        for i, j in a2, v4, v5 do
            if not ShouldShowVoiceDebugRoleViews() or v6 == nil then
                v2 = false
            elseif j ~= nil then
                v1 = u26[j]
                v2 = false

                if v1 ~= nil then
                    v2 = v1[v6] == true
                end
            else
                v2 = false
            end

            if v2 then
                table.insert(v3, j)
            end
        end

        return v3
    end,
}