-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.LCSkinnedToSchema.LCSkinnedToSchema
-- Decompile time: 5.55 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

return {
    fflag = require(Parent.flags.getEngineFeatureEngineUGCValidationConsolidateAccessorySkinning),
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {ValidationEnums.SharedDataMember.renderMeshesData},
    run = function(a1, a2) -- Line: 16; upvalues: UGCValidationService (val), Constants (val), ErrorSourceStrings (val)
        local Handle = a2.rootInstance:FindFirstChild("Handle")
        local Handle_2 = a2.renderMeshesData.Handle

        if Handle == nil or Handle_2 == nil then
            error("Schema should have ensured data exists for handle")
        end

        local v1 = {}

        for i, j in Handle_2.editable:GetBones() do
            table.insert(v1, (Handle_2.editable:GetBoneName(j)))
        end

        local v2 = {(UGCValidationService:GetSkinnedJointNamesFromEditableMesh(Handle_2.editable))}
        local EditableMeshSkinningTransferJointsInfo = UGCValidationService:GetEditableMeshSkinningTransferJointsInfo(Handle_2.editable)
        local WrapLayer = Handle:FindFirstChildOfClass("WrapLayer")

        assert(WrapLayer, "WrapLayer not found on handle")

        local v3 = WrapLayer.AutoSkin == Enum.WrapLayerAutoSkin.EnabledOverride
        a1:setReportingInstance(Handle)

        for k, n in v1 do
            if not Constants.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES[n] then
                if not Constants.R15_STANDARD_JOINT_NAMES[n] then
                    a1:fail(
                        ErrorSourceStrings.Keys.AccessorySkinning_ExtraJoint,
                        {jointName = n}
                    )
                end
            elseif not v3 then
                a1:fail(
                    ErrorSourceStrings.Keys.AccessorySkinning_TransferJointWithoutAutoSkin,
                    {jointName = n}
                )
            end
        end

        local v4 = nil
        local v5 = nil

        for m, i5 in EditableMeshSkinningTransferJointsInfo, v4, v5 do
            if not i5 then
                a1:fail(ErrorSourceStrings.Keys.AccessorySkinning_WeightNotFull)
                break
            end
        end

        if Constants.SkinningTransferRequiredTypes[a2.uploadEnum.assetType] then
            local v6

            if not v3 then
                a1:fail(
                    ErrorSourceStrings.Keys.AccessorySkinning_RequiredSkinningTransfer,
                    {assetType = a2.uploadEnum.assetType.Name}
                )
            end

            for i6, i7 in Constants.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES do
                if table.find(v2, i6) == nil then
                    a1:fail(
                        ErrorSourceStrings.Keys.AccessorySkinning_MissingTransferJoint,
                        {
                            assetType = a2.uploadEnum.assetType.Name,
                            requiredJointName = i6,
                        }
                    )
                end
            end

            v4 = nil
            v5 = nil

            for i8, i9 in v2, v4, v5 do
                if Constants.R15_STANDARD_JOINT_NAMES[i9] then
                    v6 = {}

                    for i10, i11 in Constants.ALLOWED_SKINNING_TRANSFER_JOINT_NAMES do
                        table.insert(v6, i10)
                    end

                    a1:fail(
                        ErrorSourceStrings.Keys.AccessorySkinning_NotLeaderOrFollower,
                        {jointName = i9, validJointNameList = table.concat(v6, ", ")}
                    )
                end
            end
        end
    end,
}