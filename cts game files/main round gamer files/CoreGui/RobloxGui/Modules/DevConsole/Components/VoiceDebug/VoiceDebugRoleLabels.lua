-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleLabels
-- Decompile time: 2.78 ms

local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local EventName = VoiceDebugRoleConstants.EventName
local OperationType = VoiceDebugRoleConstants.OperationType
local Text = VoiceDebugRoleConstants.Text
local u24 = {}
u24[EventName.VoiceSetupFailed] = Text.VoiceSetupFailedLabel
u24[EventName.ReJoinedVoice] = Text.Reconnected
u24[EventName.ReJoinedVoiceV2] = Text.Reconnected
u24[EventName.ClientRetryJoin] = Text.Reconnecting
u24[EventName.ClientRetryJoinWithConfig] = Text.Reconnecting
local u35 = {[EventName.ClientRetryJoin] = true, [EventName.ClientRetryJoinWithConfig] = true}
local u40 = {
    [EventName.ReJoinedVoice] = true,
    [EventName.ReJoinedVoiceV2] = true,
    [EventName.JoinedVoice] = true,
    [EventName.JoinedVoiceV2] = true,
    [EventName.VoiceSetupFailed] = true,
}
local u51 = {}
u51[EventName.JoinedVoice] = Text.JoinSucceededNote
u51[EventName.JoinedVoiceV2] = Text.JoinSucceededNote
u51[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Text.JoinedHearsNoOneNote
u51[EventName.VoiceMigration] = Text.MigrationNote
u51[EventName.ACSCleanup] = Text.TeardownConfirmedNote
local u62 = {}
u62[OperationType.ClientJoinOperation] = Text.JoinedVoiceLabel
u62[OperationType.ClientLeaveOperation] = Text.LeftVoiceLabel
u62[OperationType.ClientMuteUnmuteOperation] = Text.MicToggledLabel
u62[OperationType.ClientPeerLocalMuteUnmuteOperation] = Text.PeerHearingToggledLabel

return {
    getPlayerEventLabels = function() -- Line: 89; upvalues: ShouldShowVoiceDebugRoleViews (val), u24 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u24
    end,
    getCreatorEventNotes = function() -- Line: 96; upvalues: ShouldShowVoiceDebugRoleViews (val), u51 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u51
    end,
    getPlayerOperationLabels = function() -- Line: 103; upvalues: ShouldShowVoiceDebugRoleViews (val), u62 (val)
        if not ShouldShowVoiceDebugRoleViews() then
            return {}
        end

        return u62
    end,
    labelForEvent = function(a1, a2)
        -- Line: 47
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugViewerRole (val), u24 (val)
        -- upvalues: VoiceDebugOperationLabels (val), u51 (val), Text (val)
        -- types: a1: string, a2: string
        if not ShouldShowVoiceDebugRoleViews() then
            return ""
        end

        if a1 == VoiceDebugViewerRole.Player then
            return u24[a2] or VoiceDebugOperationLabels.labelForEventName(a2)
        end

        local v1 = VoiceDebugOperationLabels.labelForEventName(a2)
        local v2 = u51[a2]

        if v2 then
            return v1 .. Text.CreatorNoteSeparator .. v2
        end

        return v1
    end,
    labelForOperation = function(a1, a2, a3)
        -- Line: 62
        -- upvalues: ShouldShowVoiceDebugRoleViews (val), VoiceDebugViewerRole (val), u62 (val)
        -- upvalues: VoiceDebugOperationLabels (val), Text (val)
        -- types: a1: string, a2: string, a3: string
        if not ShouldShowVoiceDebugRoleViews() then
            return ""
        end

        if a1 == VoiceDebugViewerRole.Player then
            return u62[a2] or VoiceDebugOperationLabels.labelForOperationType(a2)
        end

        local v1 = a3:match("::(.+)$")

        return (VoiceDebugOperationLabels.labelForOperationType(a2))
            .. Text.OperationStateSeparator .. VoiceDebugOperationLabels.humanizeName(v1 or a3)
    end,
    isReconnecting = function(a1) -- Line: 75; upvalues: ShouldShowVoiceDebugRoleViews (val), u35 (val), u40 (val); types: a1: table
        if not ShouldShowVoiceDebugRoleViews() then
            return false
        end

        for i, j in a1 do
            if u35[j] then
                return true
            end

            if u40[j] then
                return false
            end
        end

        return false
    end,
}