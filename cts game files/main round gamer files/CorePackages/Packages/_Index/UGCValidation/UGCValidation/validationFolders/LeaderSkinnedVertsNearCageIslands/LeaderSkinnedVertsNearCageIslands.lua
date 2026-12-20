-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.LeaderSkinnedVertsNearCageIslands.LeaderSkinnedVertsNearCageIslands
-- Decompile time: 1.46 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local EyelashCageUVReferenceValues = require(Parent.EyelashCageUVReferenceValues)
local getFIntUGCValidationLeaderVertsNearCageIslandsDistance = require(Parent.flags.getFIntUGCValidationLeaderVertsNearCageIslandsDistance)
local v1 = {
    fflag = require(Parent.flags.getEngineFeatureEngineUGCValidateLeaderVertsNearCageIslands),
    categories = {
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.renderMeshesData,
        ValidationEnums.SharedDataMember.innerCagesData,
    },
}
local u45 = getFIntUGCValidationLeaderVertsNearCageIslandsDistance() / 10000

function v1.run(a1, a2)
    -- Line: 24
    -- upvalues: UGCValidationService (val), EyelashCageUVReferenceValues (val), u45 (val), ErrorSourceStrings (val)
    if a2.uploadEnum.assetType ~= Enum.AssetType.EyelashAccessory then
        return
    end

    local Handle = a2.renderMeshesData.Handle
    local Handle_2 = a2.innerCagesData.Handle

    if Handle == nil or Handle_2 == nil then
        error("Schema should have ensured data exists for handle")
    end

    if not UGCValidationService:ValidateLeaderSkinnedVertsNearCageIslands(Handle.editable, Handle_2.editable, EyelashCageUVReferenceValues, Handle_2.origin, u45) then
        a1:fail(ErrorSourceStrings.Keys.LeaderVertsNearCageIslands)
    end
end

return v1