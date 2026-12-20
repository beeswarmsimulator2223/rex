-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CageModifiedAreaValid.CageModifiedAreaValid
-- Decompile time: 7.84 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local WrapTargetCageUVReferenceValues = require(Parent.WrapTargetCageUVReferenceValues)
local CollisionTestUtil = require(Parent.util.CollisionTestUtil)
local StringUtil = require(Parent.util.StringUtil)
local u37 = game:DefineFastInt("UGCValidateExcludedUVModifyRequirements", 14)
local u43 = game:DefineFastInt("UGCValidatePartUVModifyRequirements", 45)
local u49 = game:DefineFastInt("UGCValidateRenderMeshInsideModifiedArea", 70)
local u58 = tonumber((game:DefineFastString("UGCValidateModifiedAreaPaddingModifier", "1.1")))
local v1 = {}
local u60 = {
    [Enum.AssetType.LeftShoeAccessory] = {
        allowedParts = {LeftFoot = true, LeftLowerLeg = true, LeftUpperLeg = true},
        mainParts = {LeftFoot = true},
    },
}
u60[Enum.AssetType.RightShoeAccessory] = {
    allowedParts = {RightFoot = true, RightLowerLeg = true, RightUpperLeg = true},
    mainParts = {RightFoot = true},
}
v1.categories = {ValidationEnums.UploadCategory.LAYERED_CLOTHING}
v1.requiredData = {
    ValidationEnums.SharedDataMember.innerCagesData,
    ValidationEnums.SharedDataMember.outerCagesData,
    ValidationEnums.SharedDataMember.renderMeshesData,
}
v1.conditionalData = {}
v1.expectedFailures = {}

local function gatherUVs(a1) -- Line: 80; upvalues: WrapTargetCageUVReferenceValues (val); types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i in a1, v2, v3 do
        for j, k in (assert(WrapTargetCageUVReferenceValues[i], "Body area not found in UV reference values")) do
            table.insert(v1, k)
        end
    end

    return v1
end

local function lazyGetUVsExcludedForAssetType(a1)
    -- Line: 92
    -- upvalues: WrapTargetCageUVReferenceValues (val), gatherUVs (val)
    -- types: a1: table
    if not a1.uVsDisallowedForAssetType then
        local v1 = {}

        for i in WrapTargetCageUVReferenceValues do
            if not a1.allowedParts[i] then
                v1[i] = true
            end
        end

        a1.uVsDisallowedForAssetType = gatherUVs(v1)
    end

    return a1.uVsDisallowedForAssetType
end

local function lazyGetUVsForAssetType(a1) -- Line: 106; upvalues: gatherUVs (val); types: a1: table
    if not a1.uVsForAssetType then
        a1.uVsForAssetType = gatherUVs(a1.allowedParts)
    end

    return a1.uVsForAssetType
end

local function lazyGetMainUVsForAssetType(a1) -- Line: 113; upvalues: gatherUVs (val); types: a1: table
    if not a1.mainUVsForAssetType then
        a1.mainUVsForAssetType = gatherUVs(a1.mainParts)
    end

    return a1.mainUVsForAssetType
end

function v1.run(a1, a2)
    -- Line: 120
    -- upvalues: u60 (val), lazyGetUVsExcludedForAssetType (val), UGCValidationService (val), u37 (val)
    -- upvalues: ErrorSourceStrings (val), StringUtil (val), gatherUVs (val), u43 (val), u58 (val)
    -- upvalues: CollisionTestUtil (val), u49 (val)
    local assetType = a2.uploadEnum.assetType
    local v1 = u60[assetType]

    if not v1 then
        return
    end

    local Handle = a2.innerCagesData.Handle
    local Handle_2 = a2.outerCagesData.Handle

    if Handle and Handle_2 then
        local v2, v3, v4, v5
        local origin_2 = Handle.origin
        local origin = Handle_2.origin
        local v6 = lazyGetUVsExcludedForAssetType(v1)

        if #v6 > 0 then
            v5, v2, v3 = UGCValidationService:CalculateEditableMeshNumModifiedCageUVsInSet(v6, Handle.editable, origin_2, Handle_2.editable, origin)
            assert(v5 == #v6, "all the UVs in allExcludedUVsForBodyArea sent in to CalculateEditableMeshNumModifiedCageUVsInSet should be unique")

            if v2 ~= 0 then
                v4 = v3 / v2 * 100

                if u37 < v4 then
                    a1:fail(
                        ErrorSourceStrings.Keys.CageUV_TooManyExcludedModified,
                        {
                            modifiedPercent = tostring((math.floor(v4))),
                            assetTypeName = assetType.Name,
                            maxPercent = tostring(u37),
                            allowedArea = StringUtil.keysToString(v1.allowedParts, "/"),
                        }
                    )
                end
            end
        end

        if not v1.mainUVsForAssetType then
            v1.mainUVsForAssetType = gatherUVs(v1.mainParts)
        end

        local mainUVsForAssetType = v1.mainUVsForAssetType

        if #mainUVsForAssetType > 0 then
            v5, _, v3 = UGCValidationService:CalculateEditableMeshNumModifiedCageUVsInSet(mainUVsForAssetType, Handle.editable, origin_2, Handle_2.editable, origin)
            assert(v5 == #mainUVsForAssetType, "all the UVs in allUVsForBodyArea sent in to CalculateEditableMeshNumModifiedCageUVsInSet should be unique")

            v4 = v3 / v5 * 100

            if v4 < u43 then
                a1:fail(
                    ErrorSourceStrings.Keys.CageUV_TooFewMainModified,
                    {
                        assetTypeName = assetType.Name,
                        requiredPercent = tostring(u43),
                        mainArea = StringUtil.keysToString(v1.mainParts, "/"),
                        currentPercent = tostring((math.floor(v4))),
                    }
                )
            end
        end

        if not v1.uVsForAssetType then
            v1.uVsForAssetType = gatherUVs(v1.allowedParts)
        end

        local uVsForAssetType = v1.uVsForAssetType

        if not (#uVsForAssetType > 0) then
            return
        end

        local Handle_3 = a2.renderMeshesData.Handle

        if not Handle_3 then
            return
        end

        v2, v3 = UGCValidationService:CalculateEditableMeshModifiedCageBoundingBox(uVsForAssetType, Handle.editable, origin_2, Handle_2.editable, origin)
        local EditableMeshVerts = UGCValidationService:GetEditableMeshVerts(Handle_3.editable)

        if EditableMeshVerts and #EditableMeshVerts ~= 0 then
            v3 = v3 * u58
            local v7 = 0
            local v8 = nil

            for i, j in EditableMeshVerts, v8 do
                if CollisionTestUtil.pointInAxisAlignedBounds(j, v2, v3) then
                    v7 = v7 + 1
                end
            end

            local v9 = v7 / #EditableMeshVerts * 100

            if v9 < u49 then
                v8 = StringUtil.keysToString(v1.allowedParts, "/")
                a1:fail(
                    ErrorSourceStrings.Keys.CageUV_RenderMeshOutsideModifiedArea,
                    {
                        currentPercent = tostring((math.floor(v9))),
                        allowedArea = v8,
                        requiredPercent = tostring(u49),
                    }
                )
            end

            return
        end

        a1:fail(ErrorSourceStrings.Keys.CageUV_RenderMeshBoundsCheckFailed)
    end
end

return v1