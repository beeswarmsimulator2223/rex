-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useDraftRestoreEffect
-- Decompile time: 5.46 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)
local MomentsDraftStorage = require(MomentsCreation.Storage.MomentsDraftStorage)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local FailureReason = require(MomentsCreation.Enums.FailureReason)

require(MomentsCreation.Types.CreationFlowTypes)

local FFlagMomentsCommentsCreatorControl = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local FFlagMomentsTTSDraftRestore = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)
local FFlagMomentsTTSVoiceSelector = require(MomentsCreation.Flags.FFlagMomentsTTSVoiceSelector)
local defaultCreationTools = require(MomentsCreation.Tools.defaultCreationTools)
local voiceTool = require(MomentsCreation.Tools.voiceTool)
local voiceCatalog = require(MomentsCreation.Components.Voice.voiceCatalog)
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames

local function withCreationSession(a1)
    -- Line: 48
    -- upvalues: SessionManager (val), FunnelEventNames (val), Cryo (val), makeCreationEventFields (val)
    -- types: a1: table
    return Cryo.Dictionary.join(a1, makeCreationEventFields.makeCreationBaseFields((SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow))))
end

local function withAvailableVoice(a1) -- Line: 55; upvalues: FFlagMomentsTTSVoiceSelector (val), voiceCatalog (val)
    if FFlagMomentsTTSVoiceSelector and voiceCatalog.getVoiceById(a1.voiceId) ~= nil then
        return a1
    end

    local v1 = table.clone(a1)
    v1.voiceId = voiceCatalog.getDefaultVoiceId()

    return v1
end

return function(a1, a2)
    -- Line: 64
    -- upvalues: GetCreationFlowStore (val), React (val), MomentsDraftStorage (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), FailureReason (val), FFlagMomentsCommentsCreatorControl (val)
    -- upvalues: FFlagMomentsTTSDraftRestore (val), defaultCreationTools (val), voiceTool (val)
    -- upvalues: FFlagMomentsTTSVoiceSelector (val), voiceCatalog (val), CreationFlowState (val)
    -- upvalues: withCreationSession (val)
    -- types: a2: boolean?
    local u4 = GetCreationFlowStore(false)
    local v1 = {u4, a1, a2}

    React.useEffect(
        function()
            -- Line: 67
            -- upvalues: a2 (val), u4 (val), a1 (val), MomentsDraftStorage (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), FailureReason (upval), FFlagMomentsCommentsCreatorControl (upval)
            -- upvalues: FFlagMomentsTTSDraftRestore (upval), defaultCreationTools (upval), voiceTool (upval)
            -- upvalues: FFlagMomentsTTSVoiceSelector (upval), voiceCatalog (upval), CreationFlowState (upval)
            -- upvalues: withCreationSession (upval)
            if a2 then
                return
            end

            if u4.getSelectedCapture(false) == nil and next(u4.getEditsMap(false)) == nil then
                if a1 == nil then
                    return
                end

                local v1, v2 = MomentsDraftStorage.load()

                if v2 ~= nil then
                    fireAnalyticsEvent(
                        EventNames.DraftRestoreFailedEvent,
                        {reason = v2}
                    )
                    return
                end

                if v1 == nil then
                    return
                end

                local v3 = nil

                for i, j in a1.getCaptures(false) do
                    if j.LocalId == v1.captureRef.localId then
                        v3 = j
                        break
                    end
                end

                if v3 == nil then
                    MomentsDraftStorage.clear()

                    fireAnalyticsEvent(
                        EventNames.DraftRestoreFailedEvent,
                        {reason = FailureReason.CaptureDeleted}
                    )

                    return
                end

                u4.onSelectedCaptureUpdated(v3)
                u4.updateDescription(v1.description or "")

                if FFlagMomentsCommentsCreatorControl then
                    u4.updateCommentsEnabled(v1.commentsEnabled ~= false)
                end

                for k, v in pairs(v1.edits) do
                    if not FFlagMomentsTTSDraftRestore or k ~= "voice" then
                        u4.setCommittedEdit(k, v)
                    end
                end

                if FFlagMomentsTTSDraftRestore
                    and v1.edits.voice ~= nil
                    and table.find(defaultCreationTools, voiceTool) ~= nil then
                    local v4
                    local voice = v1.edits.voice

                    if not FFlagMomentsTTSVoiceSelector
                        or voiceCatalog.getVoiceById(voice.voiceId) == nil then
                        local v5 = table.clone(voice)
                        v5.voiceId = voiceCatalog.getDefaultVoiceId()
                        v4 = v5
                    else
                        v4 = voice
                    end

                    u4.setCommittedEdit("voice", v4)
                    u4.setPendingRestoredVoice(v4)
                end

                u4.updateCurrentState(CreationFlowState.Preview)

                fireAnalyticsEvent(
                    EventNames.DraftRestoreSucceededEvent,
                    withCreationSession({})
                )
            end
        end,
        v1
    )
end