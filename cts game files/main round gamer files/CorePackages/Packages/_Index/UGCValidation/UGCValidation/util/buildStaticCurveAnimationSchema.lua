-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.buildStaticCurveAnimationSchema
-- Decompile time: 6.57 ms

local convertBoneSchemaToChildren, u79
local Parent = script.Parent.Parent
local AssetCalculator = require(Parent.util.AssetCalculator)
local R15plusUtils = require(Parent.util.R15plusUtils)
local u11 = {
    "ChinRaiserUpperLip",
    "ChinRaiser",
    "FlatPucker",
    "Funneler",
    "LowerLipSuck",
    "LipPresser",
    "LipsTogether",
    "MouthLeft",
    "MouthRight",
    "Pucker",
    "UpperLipSuck",
    "LeftCheekPuff",
    "LeftDimpler",
    "LeftLipCornerDown",
    "LeftLowerLipDepressor",
    "LeftLipCornerPuller",
    "LeftLipStretcher",
    "LeftUpperLipRaiser",
    "RightCheekPuff",
    "RightDimpler",
    "RightLipCornerDown",
    "RightLowerLipDepressor",
    "RightLipCornerPuller",
    "RightLipStretcher",
    "RightUpperLipRaiser",
    "JawDrop",
    "JawLeft",
    "JawRight",
    "Corrugator",
    "LeftBrowLowerer",
    "LeftOuterBrowRaiser",
    "LeftNoseWrinkler",
    "LeftInnerBrowRaiser",
    "RightBrowLowerer",
    "RightOuterBrowRaiser",
    "RightInnerBrowRaiser",
    "RightNoseWrinkler",
    "EyesLookDown",
    "EyesLookLeft",
    "EyesLookUp",
    "EyesLookRight",
    "LeftCheekRaiser",
    "LeftEyeUpperLidRaiser",
    "LeftEyeClosed",
    "RightCheekRaiser",
    "RightEyeUpperLidRaiser",
    "RightEyeClosed",
    "TongueDown",
    "TongueOut",
    "TongueUp",
}
local u62 = {
    Head = {"Spine", "Chest"},
    LeftUpperArm = {"Spine", "Chest", "LeftClavicle"},
    RightUpperArm = {"Spine", "Chest", "RightClavicle"},
}

local function buildPositionCurveSchema() -- Line: 83
    return {
        ClassName = "Vector3Curve",
        Name = "Position",
        _optional = true,
        _children = {
            {ClassName = "FloatCurve", Name = "X", _optional = true},
            {ClassName = "FloatCurve", Name = "Y", _optional = true},
            {ClassName = "FloatCurve", Name = "Z", _optional = true},
        },
    }
end

local function buildRotationCurveSchema() -- Line: 96
    return {
        ClassName = "EulerRotationCurve",
        Name = "Rotation",
        _optional = true,
        _children = {
            {ClassName = "FloatCurve", Name = "X", _optional = true},
            {ClassName = "FloatCurve", Name = "Y", _optional = true},
            {ClassName = "FloatCurve", Name = "Z", _optional = true},
        },
    }
end

local function buildFaceControlsSchema() -- Line: 109; upvalues: u11 (val)
    local v1 = {}

    for i, j in u11 do
        table.insert(
            v1,
            {ClassName = "FloatCurve", _optional = true, Name = j}
        )
    end

    return {ClassName = "Folder", Name = "FaceControls", _optional = true, _children = v1}
end

function convertBoneSchemaToChildren(a1, a2)
    -- Line: 129
    -- upvalues: buildPositionCurveSchema (val), buildRotationCurveSchema (val), convertBoneSchemaToChildren (val)
    -- types: a2: table?
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        if j.ClassName == "Bone" then
            v1 = {}
            table.insert(v1, (buildPositionCurveSchema()))
            table.insert(v1, (buildRotationCurveSchema()))

            if j._children then
                for k, n in (convertBoneSchemaToChildren(j._children, v5)) do
                    table.insert(v1, n)
                end
            end

            if v5 and v5[i] then
                for m, i5 in v5[i] do
                    table.insert(v1, i5)
                end
            end

            table.insert(
                v2,
                {ClassName = "Folder", _optional = true, Name = i, _children = v1}
            )
        end
    end

    return v2
end

function u79(a1, a2)
    -- Line: 176
    -- upvalues: buildPositionCurveSchema (val), buildRotationCurveSchema (val), AssetCalculator (val), u79 (ref)
    -- upvalues: R15plusUtils (val), u62 (val), convertBoneSchemaToChildren (val), buildFaceControlsSchema (val)
    -- types: a1: string, a2: table
    local v1, v2
    local v3 = {}

    table.insert(v3, (buildPositionCurveSchema()))
    table.insert(v3, (buildRotationCurveSchema()))

    local v4 = AssetCalculator.getBodyPartsToParents()
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        v2 = {}

        for k, n in v4 do
            if n == j then
                table.insert(v2, k)
            end
        end

        v5[j] = (u79(j, v2))
    end

    v6 = nil

    for m, i5 in a2, v6 do
        table.insert(v3, v5[i5])
    end

    local v8 = R15plusUtils.getAvatarBoneSchema(v1)

    if next(v8) ~= nil then
        v6 = {}

        if v1 == "UpperTorso" then
            local v9, v10
            local v11 = nil
            local v12 = nil

            for i6, i7 in u62, v11, v12 do
                if v5[i6] then
                    v9 = nil
                    v10 = nil

                    for i8, i9 in i7, v9, v10 do
                        if not v6[i9] then
                            v6[i9] = {}
                        end

                        table.insert(v6[i9], v5[i6])
                    end
                end
            end
        end

        for i10, i11 in (convertBoneSchemaToChildren(v8, v6)) do
            table.insert(v3, i11)
        end
    end

    if v1 == "Head" then
        table.insert(v3, (buildFaceControlsSchema()))
    end

    return {ClassName = "Folder", _optional = true, Name = v1, _children = v3}
end

return ((function() -- Line: 242; upvalues: AssetCalculator (val), u79 (ref)
    local v1 = {}

    for i, j in (AssetCalculator.getBodyPartsToParents()) do
        if j == "LowerTorso" then
            table.insert(v1, i)
        end
    end

    return {
        ClassName = "CurveAnimation",
        _children = {
            {ClassName = "AnimationRigData"},
            {ClassName = "MarkerCurve", _optional = true},
            {ClassName = "Folder", Name = "HumanoidRootPart", _children = {(u79("LowerTorso", v1))}},
        },
    }
end)())