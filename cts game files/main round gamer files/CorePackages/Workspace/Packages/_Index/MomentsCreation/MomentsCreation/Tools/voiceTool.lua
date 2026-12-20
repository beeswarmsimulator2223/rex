-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.voiceTool
-- Decompile time: 2.06 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local EventNames = MomentsCommon.Analytics.EventNames
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)

require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
local VoiceEditor = require(MomentsCreation.Components.Voice.VoiceEditor)
local VoicePreviewLayer = require(MomentsCreation.Components.Voice.VoicePreviewLayer)

return {
    kind = "voice",
    presentation = "Step",
    zIndex = 4,
    step = CreationFlowState.Voice,
    cta = {
        localizationKey = "Feature.Moments.Action.AddVoice",
        order = 4,
        commitRequiresEdit = true,
        icon = BuilderIcons.Icon.FiveVerticalLinesWave,
        analyticsEvent = EventNames.EditingFlowVoiceButtonPressed,
        commitAnalyticsEvent = EventNames.EditingFlowVoiceDoneButtonPressed,
        cancelAnalyticsEvent = EventNames.EditingFlowVoiceDeleteChangePressed,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video},
    createSession = function() -- Line: 40; upvalues: createEditSession (val)
        return createEditSession()
    end,
    renderEditor = function(a1) -- Line: 43; upvalues: React (val), VoiceEditor (val)
        return React.createElement(
            VoiceEditor,
            {layoutOrder = 2, controller = a1}
        )
    end,
    renderPreviewLayer = function(a1, a2) -- Line: 46; upvalues: React (val), VoicePreviewLayer (val)
        return React.createElement(
            VoicePreviewLayer,
            {zIndex = 4, controller = a1, ctx = a2}
        )
    end,
    toEdits = function(a1) -- Line: 49
        if a1 ~= nil and a1.text ~= "" then
            return {tts = a1}
        end

        return {}
    end,
}