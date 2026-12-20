-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AssetBoundsValid.AssetBoundsValid
-- Decompile time: 7.48 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local BoundsCalculator = require(Parent.util.BoundsCalculator)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.FULL_BODY,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    conditionalData = {ValidationEnums.SharedDataMember.renderMeshesData},
    expectedFailures = {},
}

local function getScaleTypeFromInstance(a1) -- Line: 25; upvalues: Constants (val); types: a1: userdata
    local AvatarPartScaleType = a1:FindFirstChild("AvatarPartScaleType")

    if AvatarPartScaleType and Constants.AvatarPartScaleTypes[AvatarPartScaleType.Value] then
        return AvatarPartScaleType.Value
    end

    return nil
end

local function getConsistentScaleType(a1, a2, a3)
    -- Line: 33
    -- upvalues: Constants (val), ErrorSourceStrings (val)
    -- types: a1: userdata
    local AvatarPartScaleType_2, Value, v1
    local v2 = Constants.ASSET_TYPE_INFO[a2]
    local v3 = nil

    if Enum.AssetType.DynamicHead == a2 then
        local AvatarPartScaleType = a1:FindFirstChild("AvatarPartScaleType")

        if AvatarPartScaleType and Constants.AvatarPartScaleTypes[AvatarPartScaleType.Value] then
            return AvatarPartScaleType.Value
        end

        return nil
    end

    local v4, v5 = a1, a3

    for k in pairs(v2.subParts) do
        v1 = v4:FindFirstChild(k)

        if v1 then
            AvatarPartScaleType_2 = v1:FindFirstChild("AvatarPartScaleType")
            Value = if not AvatarPartScaleType_2 then
                nil
            else
                if not Constants.AvatarPartScaleTypes[AvatarPartScaleType_2.Value] then
                    nil
                else
                    AvatarPartScaleType_2.Value

            if Value then
                if v3 == nil then
                    v3 = Value
                elseif v3 ~= Value then
                    v5:fail(ErrorSourceStrings.Keys.AssetBounds_InconsistentScaleType, nil, v4)
                    return nil
                end
            end
        end
    end

    return v3
end

local function validateMinBounds(a1, a2, a3, a4, a5)
    -- Line: 64
    -- upvalues: ErrorSourceStrings (val)
    -- types: a1: vector, a2: string, a5: userdata?
    local v1, v2
    local v3 = a3.maxMeshCorner - a3.minMeshCorner

    for i, j in {"X", "Y", "Z"} do
        v1 = v3[j]
        v2 = a1[j]

        if v1 < v2 then
            a4:fail(
                ErrorSourceStrings.Keys.AssetBounds_TooSmall,
                {
                    assetName = a2,
                    axis = j,
                    currentSize = string.format("%.2f", v1),
                    minSize = string.format("%.2f", v2),
                },
                a5
            )
        end
    end
end

local function validateMaxBounds(a1, a2, a3, a4, a5)
    -- Line: 86
    -- upvalues: ErrorSourceStrings (val)
    -- types: a1: vector, a2: string, a5: userdata?
    local v1, v2
    local v3 = a3.maxOverall - a3.minOverall

    for i, j in {"X", "Y", "Z"} do
        v1 = v3[j]
        v2 = a1[j]

        if v2 < v1 then
            a4:fail(
                ErrorSourceStrings.Keys.AssetBounds_TooLarge,
                {
                    assetName = a2,
                    axis = j,
                    currentSize = string.format("%.2f", v1),
                    maxSize = string.format("%.2f", v2),
                },
                a5
            )
        end
    end
end

local function createAllBodyPartsFromRootInstance(a1) -- Line: 108; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MeshPart") then
            v1[j.Name] = j
        end
    end

    return v1
end

local function getFullBodyConsistentScaleType(a1, a2, a3)
    -- Line: 118
    -- upvalues: Constants (val), ErrorSourceStrings (val)
    -- types: a3: userdata
    local AvatarPartScaleType, Value
    local v1 = nil

    for i, j in a1 do
        AvatarPartScaleType = j:FindFirstChild("AvatarPartScaleType")

        if AvatarPartScaleType then
            if not Constants.AvatarPartScaleTypes[AvatarPartScaleType.Value] then
                a2:fail(
                    ErrorSourceStrings.Keys.ScaleTypeInvalid,
                    {ParentName = j.Name},
                    j
                )
                return nil
            end

            Value = AvatarPartScaleType.Value

            if v1 == nil then
                v1 = Value
            elseif v1 ~= Value then
                a2:fail(ErrorSourceStrings.Keys.AssetBounds_InconsistentScaleType, nil, a3)
                return nil
            end
        end
    end

    return v1
end

function v1.run(a1, a2)
    -- Line: 146
    -- upvalues: ValidationEnums (val), createAllBodyPartsFromRootInstance (val), getFullBodyConsistentScaleType (val)
    -- upvalues: Constants (val), BoundsCalculator (val), validateMinBounds (val), validateMaxBounds (val)
    -- upvalues: getConsistentScaleType (val)
    local v1, v2, v3, v4
    local rootInstance = a2.rootInstance
    local renderMeshesData = a2.renderMeshesData

    if a2.uploadCategory == ValidationEnums.UploadCategory.FULL_BODY then
        if not renderMeshesData then
            return
        end

        local v5 = createAllBodyPartsFromRootInstance(rootInstance)

        if not next(v5) then
            return
        end

        v2 = getFullBodyConsistentScaleType(v5, a1, rootInstance)

        if not v2 then
            return
        end

        v3 = Constants.FULL_BODY_BOUNDS[v2]

        if not v3 then
            return
        end

        v4, _, v1 = BoundsCalculator.calculateFullBodyBoundsFromData(v5, renderMeshesData)

        if not v4 then
            a1:fetchError("Failed to calculate full body bounds")
            return
        end

        validateMinBounds(v3.minSize, "Full body", v1, a1, rootInstance)
        validateMaxBounds(v3.maxSize, "Full body", v1, a1, rootInstance)

        return
    end

    local assetType = a2.uploadEnum.assetType
    v2 = getConsistentScaleType(rootInstance, assetType, a1)

    if not v2 then
        return
    end

    v3 = Constants.ASSET_TYPE_INFO[assetType]

    if v3 and v3.bounds and v3.bounds[v2] then
        if not renderMeshesData then
            return
        end

        v4, _, v1 = BoundsCalculator.calculateAssetBoundsFromData(rootInstance, assetType, renderMeshesData)

        if not v4 then
            a1:fetchError("Failed to calculate asset bounds for " .. assetType.Name)
            return
        end

        local Name_2 = assetType.Name
        validateMinBounds(v3.bounds[v2].minSize, Name_2, v1, a1, rootInstance)
        validateMaxBounds(v3.bounds[v2].maxSize, Name_2, v1, a1, rootInstance)
    end
end

return v1