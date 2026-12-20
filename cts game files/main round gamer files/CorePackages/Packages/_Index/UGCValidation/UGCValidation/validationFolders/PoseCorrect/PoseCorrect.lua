-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.PoseCorrect.PoseCorrect
-- Decompile time: 4.96 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local AssetCalculator = require(Parent.util.AssetCalculator)
local canBeNormalized = require(Parent.util.canBeNormalized)
local prettyPrintVector3 = require(Parent.util.prettyPrintVector3)
local u33 = game:DefineFastInt("UGCValidatePoseDegFromXYPlane", 20)
local u39 = game:DefineFastInt("UGCValidatePoseArmMinDegFromXVectorOnXYPlane", -90)
local u45 = game:DefineFastInt("UGCValidatePoseArmMaxDegFromXVectorOnXYPlane", 30)
local u51 = game:DefineFastInt("UGCValidatePoseLegMinDegFromXVectorOnXYPlane", -93)
local u57 = game:DefineFastInt("UGCValidatePoseLegMaxDegFromXVectorOnXYPlane", -60)
local v1 = {
    categories = {ValidationEnums.UploadCategory.TORSO_AND_LIMBS},
    requiredData = {ValidationEnums.SharedDataMember.rootInstance},
    expectedFailures = {},
}

local function validateAngleFromXYPlane(a1, a2, a3, a4)
    -- Line: 38
    -- upvalues: u33 (val), ErrorSourceStrings (val)
    -- types: a3: vector, a4: vector
    local v1 = math.deg((math.acos((a3:Dot(a4)))))

    if u33 < v1 then
        a1:fail(
            ErrorSourceStrings.Keys.Pose_AngleFromXYPlane,
            {
                assetName = a2.Name,
                angle = string.format("%d", v1),
                limit = string.format("%d", u33),
            }
        )
    end
end

local function validateAngleFromWorldXVectorOnXYPlane(a1, a2, a3, a4, a5, a6)
    -- Line: 54
    -- upvalues: ErrorSourceStrings (val), prettyPrintVector3 (val)
    -- types: a3: vector, a4: vector, a5: number, a6: number
    local v1 = math.deg((math.acos((a3:Dot(a4)))))

    if not (0 < a3.Y) then
        v1 = -v1
    end

    if v1 < a5 or a6 < v1 then
        a1:fail(
            ErrorSourceStrings.Keys.Pose_AngleOnXYPlane,
            {
                assetName = a2.Name,
                angle = string.format("%d", v1),
                xVector = prettyPrintVector3(a4),
                minAngle = string.format("%d", a5),
                maxAngle = string.format("%d", a6),
            }
        )
    end
end

local function getAssetTypeFromUploadEnum(a1) -- Line: 76
    if a1.uploadEnum and a1.uploadEnum.assetType then
        return a1.uploadEnum.assetType
    end

    return nil
end

function v1.run(a1, a2)
    -- Line: 83
    -- upvalues: AssetCalculator (val), ErrorSourceStrings (val), canBeNormalized (val), validateAngleFromXYPlane (val)
    -- upvalues: u39 (val), u45 (val), u51 (val), u57 (val), validateAngleFromWorldXVectorOnXYPlane (val)
    local assetType, v1, v2
    local rootInstance = a2.rootInstance

    if not (if not a2.uploadEnum then
        nil
    else
        if not a2.uploadEnum.assetType then nil else a2.uploadEnum.assetType) then
        return
    end

    if assetType ~= Enum.AssetType.LeftArm
        and assetType ~= Enum.AssetType.RightArm
        and assetType ~= Enum.AssetType.LeftLeg
        and assetType ~= Enum.AssetType.RightLeg then
        return
    end

    local v3 = AssetCalculator.calculateAssetCFrame(assetType, rootInstance)

    if not v3 then
        a1:fail(
            ErrorSourceStrings.Keys.Pose_CFrameCalculationFailed,
            {assetName = assetType.Name}
        )
        return
    end

    local v4 = v3.YVector.Unit
        - Vector3.new(0, 0, 1) * v3.YVector.Unit:Dot((Vector3.new(0, 0, 1)))

    if not canBeNormalized(v4) then
        a1:fail(
            ErrorSourceStrings.Keys.Pose_PointingAlongZVector,
            {assetName = assetType.Name}
        )
        return
    end

    local v5 = -v4.Unit
    validateAngleFromXYPlane(a1, assetType, v5, -v3.YVector.Unit)

    local v6 = if assetType == Enum.AssetType.RightArm then
        Vector3.new(1, 0, 0)
    else
        if assetType ~= Enum.AssetType.RightLeg then
            Vector3.new(-1, -0, -0)
        else
            Vector3.new(1, 0, 0)

    if assetType == Enum.AssetType.RightArm then
        v2 = u39
        v1 = u45
    elseif assetType ~= Enum.AssetType.LeftArm then
        v2 = u51
        v1 = u57
    else
        v2 = u39
        v1 = u45
    end

    validateAngleFromWorldXVectorOnXYPlane(a1, assetType, v5, v6, v2, v1)
end

return v1