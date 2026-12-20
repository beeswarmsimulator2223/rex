-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Thunks.SaveAsMakeupLookThunk
-- Decompile time: 8.46 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local createMakeupLook = require(AvatarExperienceCatalog.Api.CreateMakeupLook.createMakeupLook)
local Parent = AvatarExperienceCatalog.Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local PerformFetch = require(Parent.Http).PerformFetch
local Promise = require(Parent.Promise)
local ToastRodux = require(Parent.ToastRodux)
local mutedError = (require(Parent.Loggers)).mutedError
local Constants = AvatarExperienceCommon.Constants
local AVATAR_EDITOR_CONSTANTS = AvatarExperienceCommon.Constants.AVATAR_EDITOR_CONSTANTS
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local isMakeupOrEyebrowEyelashAssetType = AvatarExperienceCommon.Utils.isMakeupOrEyebrowEyelashAssetType
local Constants_2 = AvatarExperienceAnalytics.Constants
local AVATAR_EDITOR_SERVICE_COUNTER_STATUS = Constants_2.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local reportAvatarEventCounterNoAnalyticsArgument = AvatarExperienceAnalytics.reportAvatarEventCounterNoAnalyticsArgument
local reportAvatarEditorServiceCounter = AvatarExperienceAnalytics.reportAvatarEditorServiceCounter
local reportAvatarEventCounterV1 = AvatarExperienceAnalytics.reportAvatarEventCounterV1
local FIntAXLookOutfitCreationDelayMs = AvatarExperienceFlags.FIntAXLookOutfitCreationDelayMs
local FFlagAXMISSaveWearFix = AvatarExperienceFlags.FFlagAXMISSaveWearFix
local FFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceFlags.FFlagAXAvatarEditorServiceTelemetryV2
local FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceFlags.FFlagAXDeprecateAvatarEditorServiceTelemetryV1
local u52 = {
    toastMessage = "Feature.Avatar.Message.UnknownErrorCreatingMakeupLook",
    isLocalized = false,
    toastType = ToastType.InformationMessage,
}

return function(a1, a2, a3, a4, a5)
    -- Line: 40
    -- upvalues: PerformFetch (val), AVATAR_EDITOR_CONSTANTS (val), FFlagAXMISSaveWearFix (val)
    -- upvalues: isMakeupOrEyebrowEyelashAssetType (val), mutedError (val), Promise (val), Constants (val)
    -- upvalues: FIntAXLookOutfitCreationDelayMs (val), FFlagAXAvatarEditorServiceTelemetryV2 (val)
    -- upvalues: reportAvatarEditorServiceCounter (val), Constants_2 (val), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (val)
    -- upvalues: createMakeupLook (val), reportAvatarEventCounterV1 (val), SetCurrentToastMessage (val), u52 (val)
    -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (val), reportAvatarEventCounterNoAnalyticsArgument (val)
    -- types: a4: function?, a5: function?
    return PerformFetch.Single(
        AVATAR_EDITOR_CONSTANTS.CreateMakeupLookKey,
        function(a1_2)
            -- Line: 47
            -- upvalues: FFlagAXMISSaveWearFix (upval), a3 (val), isMakeupOrEyebrowEyelashAssetType (upval)
            -- upvalues: mutedError (upval), Promise (upval), a5 (val), Constants (upval), a2 (val)
            -- upvalues: FIntAXLookOutfitCreationDelayMs (upval), FFlagAXAvatarEditorServiceTelemetryV2 (upval)
            -- upvalues: reportAvatarEditorServiceCounter (upval), Constants_2 (upval)
            -- upvalues: AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), createMakeupLook (upval), a1 (val), a4 (val)
            -- upvalues: reportAvatarEventCounterV1 (upval), SetCurrentToastMessage (upval), u52 (upval)
            -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
            -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval)
            local v1 = a1_2:getState()
            local BodyColor3s = v1.AvatarExperience.AvatarEditor.Character.BodyColor3s
            local AvatarScales = v1.AvatarExperience.AvatarEditor.Character.AvatarScales
            local AvatarType = v1.AvatarExperience.AvatarEditor.Character.AvatarType
            local EquippedAssets = if not FFlagAXMISSaveWearFix then
                nil
            else
                v1.AvatarExperience.AvatarEditor.Character.EquippedAssets
            local v2 = {}

            for i, j in BodyColor3s do
                v2[i] = (j:ToHex())
            end

            local v3 = {}
            local v4 = a3
            local v5 = nil

            for k, n in v4, v5 do
                if n.itemSubType
                    and isMakeupOrEyebrowEyelashAssetType(n.itemSubType)
                    and n.selectedInTryOnManager then
                    table.insert(
                        v3,
                        {
                            id = tonumber(n.itemId),
                            meta = {order = n.order, version = tonumber(n.version)},
                        }
                    )
                end
            end

            if #v3 == 0 then
                mutedError("SaveAsMakeupLookThunk: No valid makeup assets to save")
                return Promise.resolve()
            end

            if FFlagAXMISSaveWearFix and a5 then
                v4 = a5(v1, a3)
                v5 = {}

                if v4 then
                    local v6

                    for m, i5 in v4:GetChildren() do
                        if i5:IsA("MakeupDescription") then
                            v6 = tostring(i5.assetId)
                            v5[v6] = i5.order
                        end
                    end
                end

                local v7 = nil
                local v8 = nil

                for i6, i7 in Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE, v7, v8 do
                    if EquippedAssets and EquippedAssets[i6] then
                        for i8, i9 in EquippedAssets[i6] do
                            if v5[i8] ~= nil then
                                table.insert(
                                    v3,
                                    {
                                        id = i8,
                                        meta = {
                                            order = v5[i8],
                                            version = tonumber(i9.version),
                                        },
                                    }
                                )
                            end
                        end
                    end
                end
            end

            local u129 = {
                outfitType = "Makeup",
                name = a2,
                bodyColor3s = v2,
                assets = v3,
                scale = AvatarScales,
                playerAvatarType = AvatarType,
            }
            task.spawn(function()
                -- Line: 122
                -- upvalues: FIntAXLookOutfitCreationDelayMs (upval), FFlagAXAvatarEditorServiceTelemetryV2 (upval)
                -- upvalues: reportAvatarEditorServiceCounter (upval), Constants_2 (upval)
                -- upvalues: AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), createMakeupLook (upval), a1 (upval)
                -- upvalues: u129 (val), a4 (upval), reportAvatarEventCounterV1 (upval), a1_2 (val)
                -- upvalues: SetCurrentToastMessage (upval), u52 (upval)
                -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
                -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval)
                task.wait(FIntAXLookOutfitCreationDelayMs / 1000)

                if FFlagAXAvatarEditorServiceTelemetryV2 then
                    reportAvatarEditorServiceCounter(Constants_2.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request)
                end

                return ((createMakeupLook(a1, u129)):andThen(function(a1)
                    -- Line: 134
                    -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
                    -- upvalues: Constants_2 (upval), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval), a4 (upval)
                    -- upvalues: reportAvatarEventCounterV1 (upval)
                    if FFlagAXAvatarEditorServiceTelemetryV2 then
                        reportAvatarEditorServiceCounter(Constants_2.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Success)
                    end

                    if a4 then
                        a4()
                    end

                    reportAvatarEventCounterV1(Constants_2.AVATAR_EVENT_COUNTER_NAME.AXCreateMakeupLook)
                end)):catch(function(a1)
                    -- Line: 147
                    -- upvalues: a1_2 (upval), SetCurrentToastMessage (upval), u52 (upval)
                    -- upvalues: FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
                    -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval), Constants_2 (upval)
                    -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
                    -- upvalues: AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval)
                    warn("Failed to create makeup look", a1)
                    a1_2:dispatch((SetCurrentToastMessage(u52)))

                    if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
                        reportAvatarEventCounterNoAnalyticsArgument(Constants_2.AVATAR_EDITOR_SERVICE_ERRORS.CreateOutfit)
                    end

                    if FFlagAXAvatarEditorServiceTelemetryV2 then
                        local HttpError_2 = if typeof(a1) ~= "table" then
                            nil
                        else
                            if typeof(a1.HttpError) ~= "EnumItem" then nil else a1.HttpError
                        reportAvatarEditorServiceCounter(Constants_2.AVATAR_EDITOR_SERVICE_EVENTS.CreateMakeupLook, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error, HttpError_2)
                    end
                end)
            end)

            return Promise.resolve()
        end
    )
end