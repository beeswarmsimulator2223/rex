-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Tools.generateTextTool
-- Decompile time: 2.17 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local MomentsCommon = require(Parent.MomentsCommon)

require(MomentsCreation.Types.CreationFlowTypes)

local DialogType = require(MomentsCreation.Enums.DialogType)
local GetFFlagMomentsTextGenTonePicker = require(MomentsCreation.Flags.GetFFlagMomentsTextGenTonePicker)
local GetFFlagMomentsGenerateTextInTextOverlay = require(MomentsCreation.Flags.GetFFlagMomentsGenerateTextInTextOverlay)

return {
    kind = "generateText",
    presentation = "InstantAction",
    cta = {
        localizationKey = "Feature.Moments.Action.GenerateText",
        icon = BuilderIcons.Icon.TagSparkle,
        analyticsEvent = MomentsCommon.Analytics.EventNames.EditingFlowGenerateTextButtonPressed,
        order = if not MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration() then 4 else 5,
    },
    supportedCaptureTypes = {Enum.CaptureType.Video},
    isAvailable = function(a1) -- Line: 27; upvalues: GetFFlagMomentsGenerateTextInTextOverlay (val)
        if GetFFlagMomentsGenerateTextInTextOverlay() then
            return false
        end

        return a1.canGenerateText == true
    end,
    apply = function(a1) -- Line: 35; upvalues: GetFFlagMomentsTextGenTonePicker (val), DialogType (val)
        local v1 = game:GetService("RunService"):IsStudio()
        local v2 = GetFFlagMomentsTextGenTonePicker()
            and (game:GetEngineFeature("CaptureServiceMomentTextTone") or v1)

        if v2 then
            a1.showModal({
                modalType = DialogType.GenerateTextOptions,
                modalProps = {
                    showTone = v2,
                    onSelect = function(a1_2) -- Line: 50; upvalues: a1 (val); types: a1_2: string?
                        a1.dismissModal()
                        a1.generateText(a1_2)
                    end,
                    onCancel = a1.dismissModal,
                },
            })
            return
        end

        a1.generateText()
    end,
}