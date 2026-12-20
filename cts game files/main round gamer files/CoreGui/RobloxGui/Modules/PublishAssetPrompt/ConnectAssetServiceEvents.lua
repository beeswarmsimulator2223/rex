-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.ConnectAssetServiceEvents
-- Decompile time: 10.24 ms

local AssetService = game:GetService("AssetService")
local AvatarCreationService = game:GetService("AvatarCreationService")
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)
local Parent = script.Parent
local FFlagUseSignalsForPublishAssetPrompt = require(Parent.Flags.FFlagUseSignalsForPublishAssetPrompt)

require(Parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)

local OpenPublishAssetPrompt = require(Parent.Thunks.OpenPublishAssetPrompt)
local OpenPublishAvatarPrompt = require(Parent.Thunks.OpenPublishAvatarPrompt)
local OpenPublishAvatarAssetPrompt = require(Parent.Thunks.OpenPublishAvatarAssetPrompt)
local OpenPublishMakeupLookPrompt = require(Parent.Thunks.OpenPublishMakeupLookPrompt)
local OpenResultModal = require(Parent.Thunks.OpenResultModal)
local SetHumanoidModel = require(Parent.Actions.SetHumanoidModel)
local SetAccessoryInstance = require(Parent.Actions.SetAccessoryInstance)
local SetPriceInRobux = require(Parent.Actions.SetPriceInRobux)
local OpenValidationErrorModal = require(Parent.Actions.OpenValidationErrorModal)
local PublishAssetAnalytics = require(CorePackages.Workspace.Packages.PurchasePrompt).PublishAssetAnalytics
local EngineFeature = game:GetEngineFeature("PromptImportAnimationClipFromVideoAsyncEnabled")

local function updateModelAttachmentsWithWrapDeformers(a1)
    -- Line: 33
    -- upvalues: RobloxReplicatedStorage (val)
    -- types: a1: userdata
    local WrapDeformer
    a1.Parent = RobloxReplicatedStorage

    for i, j in a1:GetChildren() do
        if j:IsA("MeshPart") then
            WrapDeformer = j:FindFirstChildWhichIsA("WrapDeformer")

            if WrapDeformer then
                for k, n in j:GetChildren() do
                    if n:IsA("Attachment") then
                        n.CFrame = WrapDeformer:GetDeformedCFrameAsync(n.CFrame)
                    end
                end
            end
        end
    end
end

local function setAnalyticsItemDetails(a1) -- Line: 57; upvalues: PublishAssetAnalytics (val)
    if not a1.instanceToPublish and not a1.serializedInstance then
        if a1.outfitToPublish then
            PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Avatar.Name)
            return
        end

        if a1.makeupLookToPublish then
            PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Makeup.Name)
            return
        end

        if a1.accessoryToPublish then
            PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, a1.accessoryType.Name)
        end

        return
    end

    PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, a1.assetType.Name)
end

return function(a1)
    -- Line: 75
    -- upvalues: ExperienceAuthService (val), EngineFeature (val), setAnalyticsItemDetails (val)
    -- upvalues: FFlagUseSignalsForPublishAssetPrompt (val), OpenPublishAssetPrompt (val), AssetService (val)
    -- upvalues: OpenPublishAvatarPrompt (val), OpenPublishMakeupLookPrompt (val), OpenPublishAvatarAssetPrompt (val)
    -- upvalues: OpenResultModal (val), AvatarCreationService (val), SignalsExperimental (val)
    -- upvalues: SetAccessoryInstance (val), SetPriceInRobux (val), updateModelAttachmentsWithWrapDeformers (val)
    -- upvalues: SetHumanoidModel (val), OpenValidationErrorModal (val)
    local v1 = {}
    table.insert(
        v1,
        (ExperienceAuthService.OpenAuthPrompt:Connect(function(a1_2, a2, a3)
            -- Line: 84
            -- upvalues: EngineFeature (upval), setAnalyticsItemDetails (upval)
            -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), a1 (val), a1 (val)
            -- upvalues: OpenPublishAssetPrompt (upval), AssetService (upval), OpenPublishAvatarPrompt (upval)
            -- upvalues: OpenPublishMakeupLookPrompt (upval), OpenPublishAvatarAssetPrompt (upval)
            local isVideoToAnimationFlow = EngineFeature and a3.isVideoToAnimationFlow

            if #a2 == 1
                and a2[1] == Enum.ExperienceAuthScope.CreatorAssetsCreate
                and not isVideoToAnimationFlow then
                setAnalyticsItemDetails(a3)

                if a3.instanceToPublish then
                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openPublishAssetPrompt(a3.instanceToPublish, a3.assetType, a1_2, a2)
                        return
                    end

                    a1:dispatch((OpenPublishAssetPrompt(a3.instanceToPublish, a3.assetType, a1_2, a2)))

                    return
                end

                if a3.serializedInstance then
                    local v1 = AssetService:DeserializeInstance(a3.serializedInstance)

                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openPublishAssetPrompt(v1, a3.assetType, a1_2, a2)
                        return
                    end

                    a1:dispatch((OpenPublishAssetPrompt(v1, a3.assetType, a1_2, a2)))

                    return
                end

                if a3.outfitToPublish then
                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openPublishAvatarPrompt(a1_2, a2)
                        return
                    end

                    a1:dispatch((OpenPublishAvatarPrompt(a1_2, a2)))

                    return
                end

                if a3.makeupLookToPublish then
                    local makeupEntries = a3.makeupEntries

                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openPublishMakeupLookPrompt(a1_2, a2, makeupEntries)
                        return
                    end

                    a1:dispatch((OpenPublishMakeupLookPrompt(a1_2, a2, makeupEntries)))

                    return
                end

                if a3.accessoryToPublish then
                    local accessoryType = a3.accessoryType

                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openPublishAvatarAssetPrompt(accessoryType, a1_2, a2)
                        return
                    end

                    a1:dispatch((OpenPublishAvatarAssetPrompt(accessoryType, a1_2, a2)))
                end
            end
        end))
    )

    table.insert(
        v1,
        (AssetService.OpenPublishResultModal:Connect(function(a1_2)
            -- Line: 144
            -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), a1 (val), a1 (val), OpenResultModal (upval)
            if FFlagUseSignalsForPublishAssetPrompt then
                a1.openResultModal(a1_2)
                return
            end

            a1:dispatch((OpenResultModal(a1_2)))
        end))
    )

    local function checkNewEventsExist() -- Line: 152; upvalues: AvatarCreationService (upval)
        return AvatarCreationService.UgcValidationSuccess and AvatarCreationService.UgcValidationFailure
    end

    if pcall(checkNewEventsExist) then
        table.insert(
            v1,
            (AvatarCreationService.UgcValidationSuccess:Connect(function(a1_2, a2, a3)
                -- Line: 160
                -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), a1 (val), a1 (val)
                -- upvalues: AvatarCreationService (upval), SignalsExperimental (upval), SetAccessoryInstance (upval)
                -- upvalues: SetPriceInRobux (upval), updateModelAttachmentsWithWrapDeformers (upval)
                -- upvalues: SetHumanoidModel (upval)
                local v1, v2, v3, v4, v5

                if not FFlagUseSignalsForPublishAssetPrompt then
                    v3 = a1:getState()
                    v4 = v3

                    if v4 then
                        v4 = true

                        if v3.promptRequest.promptInfo.promptType ~= "PublishAvatarAsset" then
                            v4 = v3.promptRequest.promptInfo.promptType == "PublishMakeupLook"
                        end
                    end

                    v1 = v4
                    v2 = v3 and v3.promptRequest.promptInfo.guid == a1_2
                else
                    v3 = a1.getPromptType(false)
                    v4 = true

                    if v3 ~= "PublishAvatarAsset" then
                        v4 = v3 == "PublishMakeupLook"
                    end

                    v1 = v4
                    v2 = a1.getGuid(false) == a1_2
                end

                if v1 then
                    local u60 = AvatarCreationService:DeserializeAvatarModel(a2)

                    if FFlagUseSignalsForPublishAssetPrompt then
                        SignalsExperimental.batch(function() -- Line: 179; upvalues: a1 (upval), u60 (val), a3 (val)
                            a1.setAccessoryInstance(u60)

                            if a3 then
                                a1.setPriceInRobux(a3)
                            end
                        end)
                        return
                    end

                    v5 = SetAccessoryInstance(u60)
                    a1:dispatch(v5)

                    if a3 then
                        v5 = SetPriceInRobux(a3)
                        a1:dispatch(v5)
                    end

                    return
                end

                if v2 then
                    local u91 = AvatarCreationService:DeserializeAvatarModel(a2)
                    updateModelAttachmentsWithWrapDeformers(u91)

                    if FFlagUseSignalsForPublishAssetPrompt then
                        SignalsExperimental.batch(function() -- Line: 202; upvalues: a1 (upval), u91 (val), a3 (val)
                            a1.setHumanoidModel(u91)
                            a1.setPriceInRobux(a3)
                        end)
                        return
                    end

                    v5 = SetHumanoidModel(u91)
                    a1:dispatch(v5)

                    v5 = SetPriceInRobux(a3)
                    a1:dispatch(v5)
                end
            end))
        )
    end

    if pcall(checkNewEventsExist) then
        table.insert(
            v1,
            (AvatarCreationService.UgcValidationFailure:Connect(function(a1_2, a2)
                -- Line: 219
                -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), a1 (val), a1 (val)
                -- upvalues: OpenValidationErrorModal (upval)
                local v1

                if not FFlagUseSignalsForPublishAssetPrompt then
                    local v2 = a1:getState()
                    v1 = v2 and v2.promptRequest.promptInfo.guid == a1_2
                else
                    v1 = a1.getGuid(false) == a1_2
                end

                if v1 then
                    if FFlagUseSignalsForPublishAssetPrompt then
                        a1.openValidationErrorModal(a2)
                        return
                    end

                    a1:dispatch((OpenValidationErrorModal(a2)))
                end
            end))
        )
    end

    return v1
end