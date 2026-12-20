-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CurveAnimationHierarchyUtils
-- Decompile time: 4.25 ms

local Parent_2 = script.Parent.Parent
local AssetCalculator = require(Parent_2.util.AssetCalculator)
local u7 = {}
local u8 = nil

function u7.getBodyPartToParentMap() -- Line: 9; upvalues: u8 (ref), AssetCalculator (val)
    if not u8 then
        u8 = AssetCalculator.getBodyPartsToParents()
    end

    return u8
end

u7.humanoidRootPartName = "HumanoidRootPart"
u7.FaceControlsName = "FaceControls"

function u7.folderHasAnimationTracks(a1) -- Line: 19; types: a1: userdata
    local v1
    local Position = a1:FindFirstChild("Position")
    local Rotation = a1:FindFirstChild("Rotation")

    if Position == nil then
        v1 = false

        if Rotation ~= nil then
            v1 = Rotation:IsA("EulerRotationCurve") or Rotation:IsA("RotationCurve")
        end
    else
        v1 = Position:IsA("Vector3Curve")

        if not v1 then
            v1 = false

            if Rotation ~= nil then
                v1 = Rotation:IsA("EulerRotationCurve") or Rotation:IsA("RotationCurve")
            end
        end
    end

    return v1
end

function u7.isBodyPartFolderNameValid(a1) -- Line: 26; upvalues: u7 (val); types: a1: string
    local v1 = true

    if u7.getBodyPartToParentMap()[a1] == nil then
        v1 = a1 == u7.humanoidRootPartName
    end

    return v1
end

function u7.getBodyPartFolderRoot(a1) -- Line: 31; upvalues: u7 (val); types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("Folder") and u7.isBodyPartFolderNameValid(j.Name) then
            return j
        end
    end

    return nil
end

function u7.areChildrenAcceptable(a1, a2) -- Line: 40; types: a1: userdata, a2: table
    if not a1 then
        return true
    end

    local function findAndRemoveMatching(a1) -- Line: 45; upvalues: a2 (val)
        for i, j in a2 do
            if j.ClassName == a1.ClassName and j.Name == a1.Name then
                table.remove(a2, i)
                return true
            end
        end

        return false
    end

    for i, j in a1:GetChildren() do
        if not findAndRemoveMatching(j) then
            return false
        end
    end

    return true
end

function u7.calculateAcceptableChildBodyPartFolders(a1) -- Line: 65; upvalues: u7 (val); types: a1: string
    local v1 = {}

    for i, j in u7.getBodyPartToParentMap() do
        if j == a1 then
            table.insert(
                v1,
                {ClassName = "Folder", Name = i}
            )
        end
    end

    return v1
end

function u7.calculateAcceptableCurveChildrenArray() -- Line: 78
    return {
        {ClassName = "FloatCurve", Name = "X"},
        {ClassName = "FloatCurve", Name = "Y"},
        {ClassName = "FloatCurve", Name = "Z"},
    }
end

function u7.containsGrandChildren(a1) -- Line: 95; types: a1: userdata?
    if not a1 then
        return false
    end

    local v1 = #a1:GetDescendants()

    return #a1:GetChildren() < v1
end

return u7