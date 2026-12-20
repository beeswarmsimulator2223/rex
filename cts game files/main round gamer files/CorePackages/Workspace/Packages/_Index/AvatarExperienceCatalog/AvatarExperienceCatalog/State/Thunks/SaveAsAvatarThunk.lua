-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Thunks.SaveAsAvatarThunk
-- Decompile time: 6.88 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local PerformFetch = require(Parent.Http).PerformFetch
local Promise = require(Parent.Promise)
local ToastRodux = require(Parent.ToastRodux)
local AVATAR_EDITOR_CONSTANTS = AvatarExperienceCommon.Constants.AVATAR_EDITOR_CONSTANTS
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local Constants = AvatarExperienceAnalytics.Constants
local AVATAR_EDITOR_SERVICE_COUNTER_STATUS = Constants.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local getGearAssetIdFromState = AvatarExperienceCommon.Utils.getGearAssetIdFromState
local setAvatarEffectDescriptions = AvatarExperienceCommon.Utils.setAvatarEffectDescriptions
local reportAvatarEventCounterNoAnalyticsArgument = AvatarExperienceAnalytics.reportAvatarEventCounterNoAnalyticsArgument
local reportAvatarEditorServiceCounter = AvatarExperienceAnalytics.reportAvatarEditorServiceCounter
local reportAvatarEventCounterV1 = AvatarExperienceAnalytics.reportAvatarEventCounterV1
local FIntAXLookOutfitCreationDelayMs = AvatarExperienceFlags.FIntAXLookOutfitCreationDelayMs
local FFlagAXSpawnEffectReplacedByOutfit = AvatarExperienceFlags.FFlagAXSpawnEffectReplacedByOutfit
local FFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceFlags.FFlagAXAvatarEditorServiceTelemetryV2
local FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceFlags.FFlagAXDeprecateAvatarEditorServiceTelemetryV1
local u44 = {
    toastMessage = "Feature.Avatar.Message.InvalidName",
    isLocalized = false,
    toastType = ToastType.InformationMessage,
}
local u46 = {
    toastMessage = "Feature.Avatar.Message.ReachedMaxOutfits",
    isLocalized = false,
    toastType = ToastType.InformationMessage,
}
local u48 = {
    toastMessage = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
    isLocalized = false,
    toastType = ToastType.InformationMessage,
}

return function(a1, a2, a3, a4)
    -- Line: 48
    -- upvalues: PerformFetch (val), AVATAR_EDITOR_CONSTANTS (val), getGearAssetIdFromState (val)
    -- upvalues: FFlagAXSpawnEffectReplacedByOutfit (val), setAvatarEffectDescriptions (val)
    -- upvalues: FIntAXLookOutfitCreationDelayMs (val), Promise (val), FFlagAXAvatarEditorServiceTelemetryV2 (val)
    -- upvalues: reportAvatarEditorServiceCounter (val), Constants (val), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (val)
    -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (val), reportAvatarEventCounterNoAnalyticsArgument (val)
    -- upvalues: reportAvatarEventCounterV1 (val), SetCurrentToastMessage (val), u44 (val), u46 (val), u48 (val)
    -- types: a1: string, a2: function, a3: table, a4: function
    return function(a1_2, a2_2)
        -- Line: 54
        -- upvalues: PerformFetch (upval), AVATAR_EDITOR_CONSTANTS (upval), getGearAssetIdFromState (upval), a2 (val)
        -- upvalues: a3 (val), FFlagAXSpawnEffectReplacedByOutfit (upval), setAvatarEffectDescriptions (upval)
        -- upvalues: FIntAXLookOutfitCreationDelayMs (upval), Promise (upval)
        -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
        -- upvalues: Constants (upval), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), a1 (val)
        -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
        -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval), reportAvatarEventCounterV1 (upval), a4 (val)
        -- upvalues: SetCurrentToastMessage (upval), u44 (upval), u46 (upval), u48 (upval)
        local avatarEditorService = a2_2.avatarEditorService
        return PerformFetch.Single(
            AVATAR_EDITOR_CONSTANTS.CreateOutfitKey,
            function(a1_2)
                -- Line: 56
                -- upvalues: getGearAssetIdFromState (upval), a2 (upval), a3 (upval)
                -- upvalues: FFlagAXSpawnEffectReplacedByOutfit (upval), setAvatarEffectDescriptions (upval)
                -- upvalues: FIntAXLookOutfitCreationDelayMs (upval), Promise (upval)
                -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
                -- upvalues: Constants (upval), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), avatarEditorService (val)
                -- upvalues: a1 (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
                -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval), reportAvatarEventCounterV1 (upval)
                -- upvalues: a4 (upval), SetCurrentToastMessage (upval), u44 (upval), u46 (upval), u48 (upval)
                local v1 = a1_2:getState()
                local u9 = Enum.HumanoidRigType[v1.AvatarExperience.AvatarEditor.Character.AvatarType]
                local u12 = getGearAssetIdFromState(v1.AvatarExperience)
                local u16 = a2(v1, a3)

                if FFlagAXSpawnEffectReplacedByOutfit and typeof(u16) == "Instance" then
                    setAvatarEffectDescriptions(u16, v1.AvatarExperience.AvatarEditor.Character.EquippedAssets)
                end

                task.spawn(function()
                    -- Line: 73
                    -- upvalues: FIntAXLookOutfitCreationDelayMs (upval), Promise (upval)
                    -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
                    -- upvalues: Constants (upval), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval)
                    -- upvalues: avatarEditorService (upval), u16 (val), u9 (val), a1 (upval), u12 (val)
                    -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
                    -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval), reportAvatarEventCounterV1 (upval)
                    -- upvalues: a4 (upval), a1_2 (val), SetCurrentToastMessage (upval), u44 (upval), u46 (upval)
                    -- upvalues: u48 (upval)
                    local v1
                    task.wait(FIntAXLookOutfitCreationDelayMs / 1000)

                    Promise.new(function(a1_3, a2)
                        -- Line: 77
                        -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval)
                        -- upvalues: reportAvatarEditorServiceCounter (upval), Constants (upval)
                        -- upvalues: AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), avatarEditorService (upval)
                        -- upvalues: u16 (upval), u9 (upval), a1 (upval), u12 (upval)
                        -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
                        -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval)
                        -- upvalues: reportAvatarEventCounterV1 (upval), a4 (upval), a1_2 (upval)
                        -- upvalues: SetCurrentToastMessage (upval), u44 (upval), u46 (upval), u48 (upval)
                        if FFlagAXAvatarEditorServiceTelemetryV2 then
                            reportAvatarEditorServiceCounter(Constants.AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request)
                        end

                        local v1 = avatarEditorService:NoPromptCreateOutfit(u16, u9, a1, u12)

                        while not v1 do
                            if FFlagAXAvatarEditorServiceTelemetryV2 then
                                reportAvatarEditorServiceCounter(Constants.AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error)
                            end

                            avatarEditorService.PromptCreateOutfitCompleted:Wait()

                            if FFlagAXAvatarEditorServiceTelemetryV2 then
                                reportAvatarEditorServiceCounter(Constants.AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request)
                            end

                            v1 = avatarEditorService:NoPromptCreateOutfit(u16, u9, a1, 0)

                            if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
                                reportAvatarEventCounterNoAnalyticsArgument(Constants.AVATAR_EDITOR_SERVICE_ERRORS.NoPromptCreateOutfit)
                            end
                        end

                        local v2, v3 = avatarEditorService.PromptCreateOutfitCompleted:Wait()

                        if v2 == Enum.AvatarPromptResult.Success then
                            if FFlagAXAvatarEditorServiceTelemetryV2 then
                                reportAvatarEditorServiceCounter(Constants.AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Success)
                            end

                            reportAvatarEventCounterV1(Constants.AVATAR_EVENT_COUNTER_NAME.AXCreateCostume)
                            a4()
                            v4()

                            return
                        end

                        if v3 == Enum.CreateOutfitFailure.InvalidName then
                            a1_2:dispatch((SetCurrentToastMessage(u44)))
                        elseif v3 == Enum.CreateOutfitFailure.OutfitLimitReached then
                            a1_2:dispatch((SetCurrentToastMessage(u46)))
                        elseif v3 == Enum.CreateOutfitFailure.Other then
                            a1_2:dispatch((SetCurrentToastMessage(u48)))
                        end

                        if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
                            reportAvatarEventCounterNoAnalyticsArgument(Constants.AVATAR_EDITOR_SERVICE_ERRORS.CreateOutfit)
                        end

                        if FFlagAXAvatarEditorServiceTelemetryV2 then
                            reportAvatarEditorServiceCounter(Constants.AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error, v3 or v2)
                        end

                        v5()
                    end)
                end)

                return Promise.resolve()
            end
        )(a1_2):catch(function(a1) -- Line: 159
        end)
    end
end