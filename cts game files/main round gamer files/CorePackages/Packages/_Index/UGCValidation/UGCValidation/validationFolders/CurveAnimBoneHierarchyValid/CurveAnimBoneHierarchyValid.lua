-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBoneHierarchyValid.CurveAnimBoneHierarchyValid
-- Decompile time: 7.53 ms

local validateHierarchyTree
local Parent = script.Parent.Parent.Parent

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local CurveAnimationHierarchyUtils = require(Parent.util.CurveAnimationHierarchyUtils)
local CurveAnimBoneHierarchyUtils = require(Parent.util.CurveAnimBoneHierarchyUtils)
local getFFlagUGCValidateRestrictNumFaceControls = require(Parent.flags.getFFlagUGCValidateRestrictNumFaceControls)
local getFIntUGCValidateMaxTotalFaceControls = require(Parent.flags.getFIntUGCValidateMaxTotalFaceControls)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    conditionalData = {ValidationEnums.SharedDataMember.curveAnimBoneData},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function buildAcceptableForFolder(a1, a2)
    -- Line: 26
    -- upvalues: CurveAnimBoneHierarchyUtils (val), CurveAnimationHierarchyUtils (val)
    -- types: a1: userdata, a2: string
    local v1

    if not CurveAnimBoneHierarchyUtils.isBoneFolderName(a1.Name) then
        v1 = CurveAnimationHierarchyUtils.calculateAcceptableChildBodyPartFolders(a1.Name)

        for i, j in CurveAnimBoneHierarchyUtils.getRootBoneNamesForBodyPart(a1.Name) do
            table.insert(
                v1,
                {ClassName = "Folder", Name = j}
            )
        end

        if a1.Name == CurveAnimationHierarchyUtils.humanoidRootPartName then
            return v1
        end

        table.insert(
            v1,
            {ClassName = "Vector3Curve", Name = "Position"}
        )

        table.insert(
            v1,
            {ClassName = "EulerRotationCurve", Name = "Rotation"}
        )

        if a1.Name == "Head" then
            table.insert(
                v1,
                {ClassName = "Folder", Name = CurveAnimationHierarchyUtils.FaceControlsName}
            )
        end

        return v1
    end

    v1 = {}
    local v2 = CurveAnimBoneHierarchyUtils.getChildBoneNames(a1.Name)
    local v3 = nil

    for k, n in v2, v3 do
        table.insert(
            v1,
            {ClassName = "Folder", Name = n}
        )
    end

    local v4 = false

    if #v2 == 1 then
        v3 = v2[1]

        for m, i5 in a1:GetChildren() do
            if i5:IsA("Folder") and i5.Name == v3 then
                v4 = true
                break
            end
        end
    end

    if not v4 then
        for i6, i7 in CurveAnimationHierarchyUtils.calculateAcceptableChildBodyPartFolders(a2) do
            table.insert(v1, i7)
        end
    end

    table.insert(
        v1,
        {ClassName = "Vector3Curve", Name = "Position"}
    )

    table.insert(
        v1,
        {ClassName = "EulerRotationCurve", Name = "Rotation"}
    )

    return v1
end

local function getFirstUnacceptableChildDetail(a1, a2) -- Line: 85; types: a1: userdata?, a2: table
    local v1

    if not a1 then
        return nil
    end

    local v2 = a2

    for i, j in a1:GetChildren() do
        v1 = false

        for k, n in v2 do
            if n.ClassName == j.ClassName and n.Name == j.Name then
                table.remove(v2, k)

                v1 = true
                break
            end
        end

        if not v1 then
            return (("unexpected %* '%*'"):format(j.ClassName, j.Name))
        end
    end

    return nil
end

local function validateFolderStructure(a1, a2, a3)
    -- Line: 107
    -- upvalues: buildAcceptableForFolder (val), getFirstUnacceptableChildDetail (val)
    -- upvalues: CurveAnimationHierarchyUtils (val), getFFlagUGCValidateRestrictNumFaceControls (val)
    -- upvalues: getFIntUGCValidateMaxTotalFaceControls (val)
    -- types: a1: userdata, a2: string, a3: string
    local v1 = getFirstUnacceptableChildDetail(a1, (buildAcceptableForFolder(a1, a3)))

    if v1 then
        return (("%* under '%*'"):format(v1, a2))
    end

    local v2 = CurveAnimationHierarchyUtils.calculateAcceptableCurveChildrenArray()
    local Position = a1:FindFirstChild("Position")

    if not CurveAnimationHierarchyUtils.areChildrenAcceptable(Position, v2) then
        return (("unexpected child under '%*/Position'"):format(a2))
    end

    v2 = CurveAnimationHierarchyUtils.calculateAcceptableCurveChildrenArray()
    local Rotation = a1:FindFirstChild("Rotation")

    if not CurveAnimationHierarchyUtils.areChildrenAcceptable(Rotation, v2) then
        return (("unexpected child under '%*/Rotation'"):format(a2))
    end

    local v3 = a1:FindFirstChild(CurveAnimationHierarchyUtils.FaceControlsName)

    if v3 then
        local Children = v3:GetChildren()

        if getFFlagUGCValidateRestrictNumFaceControls() then
            local v4 = #Children

            if getFIntUGCValidateMaxTotalFaceControls() < v4 then
                return (("FaceControls under '%*' exceeds max count (%*)"):format(a2, #Children))
            end
        end

        for i, j in Children do
            if not j:IsA("FloatCurve") then
                return (("unexpected %* '%*' under '%*/FaceControls'"):format(j.ClassName, j.Name, a2))
            end
        end
    end

    if CurveAnimationHierarchyUtils.containsGrandChildren(Position) then
        return (("'%*/Position' contains unexpected grandchildren"):format(a2))
    end

    if CurveAnimationHierarchyUtils.containsGrandChildren(Rotation) then
        return (("'%*/Rotation' contains unexpected grandchildren"):format(a2))
    end

    if CurveAnimationHierarchyUtils.containsGrandChildren(v3) then
        return (("'%*/FaceControls' contains unexpected grandchildren"):format(a2))
    end

    return nil
end

function validateHierarchyTree(a1, a2, a3, a4)
    -- Line: 158
    -- upvalues: validateFolderStructure (val), ErrorSourceStrings (val), CurveAnimationHierarchyUtils (val)
    -- upvalues: CurveAnimBoneHierarchyUtils (val), validateHierarchyTree (val)
    -- types: a1: userdata, a2: string, a3: string
    local Name_2, v1
    local v2 = validateFolderStructure(a1, a2, a3)

    if v2 then
        a4:fail(
            ErrorSourceStrings.Keys.CurveAnim_InvalidBodyPartHierarchyDetail,
            {folderName = a1.Name, detail = v2}
        )
        return
    end

    local v3, v4, v5 = a3, a2, a4

    for i, j in a1:GetChildren() do
        if j:IsA("Folder") and j.Name ~= CurveAnimationHierarchyUtils.FaceControlsName then
            Name_2 = if not CurveAnimBoneHierarchyUtils.isBoneFolderName(j.Name) then
                j.Name
            else
                v3
            v1 = ("%*/%*"):format(v4, j.Name)

            validateHierarchyTree(j, v1, Name_2, v5)
        end
    end
end

function v1.run(a1, a2) -- Line: 183; upvalues: CurveAnimationHierarchyUtils (val), validateHierarchyTree (val)
    local v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a2.curveAnimations, v3, v4 do
        v1 = {}
        v2 = CurveAnimationHierarchyUtils.getBodyPartFolderRoot(j)

        if v2 then
            table.insert(v1, v2)
        end

        for k, n in v1 do
            if CurveAnimationHierarchyUtils.isBodyPartFolderNameValid(n.Name) then
                validateHierarchyTree(n, n.Name, n.Name, v5)
            end
        end
    end
end

return v1