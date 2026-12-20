-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CurveAnimationFrameCalculator
-- Decompile time: 8.68 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local AssetCalculator = require(Parent.util.AssetCalculator)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local RigBuilder = require(Parent.util.RigBuilder)
local flags = Parent.flags
local getFIntUGCValidateMaxAnimationFPS = require(flags.getFIntUGCValidateMaxAnimationFPS)
local v1 = {}
local FaceControlsName = CurveAnimationHierarchyUtils.FaceControlsName

local function hasFloatCurveKeys(a1) -- Line: 20; types: a1: userdata
    local X = a1:FindFirstChild("X")
    local Y = a1:FindFirstChild("Y")
    local Z = a1:FindFirstChild("Z")
    local v1 = if not X then false else X:IsA("FloatCurve") and #X:GetKeys() > 0

    if not v1 then
        v1 = if not Y then false else Y:IsA("FloatCurve") and #Y:GetKeys() > 0

        if not v1 then
            if not Z then
                v1 = false
            else
                v1 = Z:IsA("FloatCurve")

                if v1 then
                    return #Z:GetKeys() > 0
                end
            end
        end
    end

    return v1
end

local function hasPositionKeys(a1) -- Line: 30; upvalues: hasFloatCurveKeys (val); types: a1: userdata?
    if not a1 or not a1:IsA("Vector3Curve") then
        return false
    end

    return (hasFloatCurveKeys(a1))
end

local function hasRotationKeys(a1) -- Line: 41; upvalues: hasFloatCurveKeys (val); types: a1: userdata?
    if not a1 or not a1:IsA("EulerRotationCurve") then
        return false
    end

    return (hasFloatCurveKeys(a1))
end

function v1.calculateAnimFramesAtOrigin(a1)
    -- Line: 52
    -- upvalues: getFIntUGCValidateMaxAnimationFPS (val), CurveAnimationHierarchyUtils (val), hasFloatCurveKeys (val)
    -- upvalues: Constants (val), FaceControlsName (val), RigBuilder (val), AssetCalculator (val)
    -- types: a1: userdata
    local v1
    local v2 = 1 / getFIntUGCValidateMaxAnimationFPS()

    local function getCurveTracks()
        -- Line: 59
        -- upvalues: CurveAnimationHierarchyUtils (upval), a1 (val), hasFloatCurveKeys (upval), Constants (upval)
        -- upvalues: FaceControlsName (upval)
        local Name, Position, Rotation
        local v1 = {}
        local v2 = CurveAnimationHierarchyUtils.getBodyPartFolderRoot(a1)

        assert(v2, "CurveAnimation must have one and only one body part Folder child or HumanoidRootPart child.")

        local Descendants = v2:GetDescendants()
        table.insert(Descendants, v2)

        local v3 = nil
        local v4 = nil

        for i, j in Descendants, v3, v4 do
            if j:IsA("Folder") and CurveAnimationHierarchyUtils.getBodyPartToParentMap()[j.Name] then
                Position = j:FindFirstChild("Position")
                Rotation = j:FindFirstChild("Rotation")
                Name = j.Name
                v1[Name] = {
                    pos = if not (if Position then
                        if Position:IsA("Vector3Curve") then hasFloatCurveKeys(Position) else false
                    else
                        false) then
                        nil
                    else
                        Position,
                    rot = if not (if Rotation then
                        if Rotation:IsA("EulerRotationCurve") then hasFloatCurveKeys(Rotation) else false
                    else
                        false) then
                        nil
                    else
                        Rotation,
                    faceControls = if j.Name ~= Constants.NAMED_R15_BODY_PARTS.Head then
                        nil
                    else
                        j:FindFirstChild(FaceControlsName),
                }
            end
        end

        return v1
    end

    local function calculateCurveAnimLength(a1) -- Line: 87
        local u1 = -1

        local function getMaxTimeFromFloatCurveChildren(a1) -- Line: 90; upvalues: u1 (ref); types: a1: userdata?
            if not a1 then
                return
            end

            for i, j in a1:GetChildren() do
                if j:IsA("FloatCurve") then
                    for k, n in j:GetKeys() do
                        u1 = math.max(u1, n.Time)
                    end
                end
            end
        end

        for i, j in a1 do
            getMaxTimeFromFloatCurveChildren(j.pos)
            getMaxTimeFromFloatCurveChildren(j.rot)
            getMaxTimeFromFloatCurveChildren(j.faceControls)
        end

        return u1
    end

    local function calculateTransformsAtTime(a1, a2) -- Line: 113; types: a1: number
        local RotationAtTime, ValueAtTime, v1
        local v2 = {}
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in a2, v3, v4 do
            if not j.pos then
                v1 = Vector3.new(0, 0, 0)
            else
                ValueAtTime = j.pos:GetValueAtTime(v5)
                v1 = Vector3.new((unpack(ValueAtTime)))
            end

            RotationAtTime = if not j.rot then
                CFrame.new()
            else
                j.rot:GetRotationAtTime(v5)
            v2[i] = RotationAtTime + v1
        end

        return v2
    end

    local function calculatePositionMagnitudeResultsAtTime(a1, a2) -- Line: 123; types: a1: number
        local ValueAtTime, v1
        local v2 = {}

        for i, j in a2 do
            if j.pos then
                ValueAtTime = j.pos:GetValueAtTime(a1)
                v1 = unpack(ValueAtTime)
                v2[i] = Vector3.new(v1).Magnitude
            end
        end

        return v2
    end

    local v3 = RigBuilder.createDefaultCharacter(false)
    local u12 = {}

    for i, j in v3:GetChildren() do
        if CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(j.Name) then
            u12[j.Name] = j
        end
    end

    local u27 = getCurveTracks()
    local v4 = calculateCurveAnimLength(u27)
    local u32 = {}
    local u33 = {}

    local function addData(a1)
        -- Line: 149
        -- upvalues: calculateTransformsAtTime (val), u27 (val), AssetCalculator (upval), u12 (val), u32 (val)
        -- upvalues: u33 (val), calculatePositionMagnitudeResultsAtTime (val)
        -- types: a1: number
        local v1 = calculateTransformsAtTime(a1, u27)
        table.insert(u32, (AssetCalculator.calculateAllTransformsForFullBody(u12, v1)))
        table.insert(u33, (calculatePositionMagnitudeResultsAtTime(a1, u27)))
    end

    local v5 = 0

    while v5 <= v4 do
        v1 = calculateTransformsAtTime(v5, u27)
        table.insert(u32, (AssetCalculator.calculateAllTransformsForFullBody(u12, v1)))
        table.insert(u33, (calculatePositionMagnitudeResultsAtTime(v5, u27)))

        v5 = v5 + v2
    end

    if v4 >= 0 then
        local v6 = calculateTransformsAtTime(v4, u27)
        table.insert(u32, (AssetCalculator.calculateAllTransformsForFullBody(u12, v6)))
        table.insert(u33, (calculatePositionMagnitudeResultsAtTime(v4, u27)))
    end

    v3:Destroy()

    return u32, v4, u33, u27
end

return v1