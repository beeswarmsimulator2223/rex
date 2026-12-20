-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.ModelUtils
-- Decompile time: 9.58 ms

local disableScripts, removeInstancesStrict, removeUI
local CollectionService = game:GetService("CollectionService")
local u5 = {
    Accessory = "Accessory",
    CharacterMesh = "CharacterMesh",
    Decal = "Decal",
    MeshPart = "MeshPart",
    Pants = "Pants",
    Part = "Part",
    Shirt = "Shirt",
    ShirtGraphic = "ShirtGraphic",
    SpecialMesh = "SpecialMesh",
    SurfaceAppearance = "SurfaceAppearance",
}

local function findObjectOfNameAndTypeName(a1, a2, a3) -- Line: 62; types: a1: string, a2: string, a3: userdata
    if a3 == nil then
        return nil
    end

    for i, j in (a3:GetDescendants()) do
        if j:IsA(a2) and j.Name == a1 then
            return j
        end
    end

    return nil
end

local function getHead(a1) -- Line: 75; upvalues: findObjectOfNameAndTypeName (val); types: a1: userdata
    if not a1 then
        return nil
    end

    local Parent = nil
    local FaceControls = if a1 ~= nil then a1:FindFirstChildWhichIsA("FaceControls", true) else nil

    if FaceControls ~= nil and FaceControls.Parent then
        if FaceControls.Parent.ClassName == "MeshPart"
            or FaceControls.Parent.ClassName == "Part" then
            Parent = FaceControls.Parent
        end
    end

    if not Parent then
        Parent = findObjectOfNameAndTypeName("Head", "MeshPart", a1)
    end

    if not Parent then
        Parent = findObjectOfNameAndTypeName("Head", "Part", a1)
    end

    return Parent
end

local function getAnimator(a1, a2) -- Line: 108; types: a1: userdata, a2: number
    local v1
    local v2 = nil

    if not (a2 > 0) then
        v1 = a1:FindFirstChildWhichIsA("Humanoid")
    else
        local Humanoid = a1:WaitForChild("Humanoid", a2)
        v1 = if not Humanoid then
            a1:FindFirstChildWhichIsA("Humanoid")
        else
            if not Humanoid:IsA("Humanoid") then a1:FindFirstChildWhichIsA("Humanoid") else Humanoid
    end

    if v1 ~= nil then
        v2 = if not (a2 > 0) then v1:FindFirstChild("Animator") else v1:WaitForChild("Animator", a2)
    end

    if v2 == nil then
        v2 = a1:FindFirstChildWhichIsA("Animator", true)
    end

    return v2
end

local u11 = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "Torso",
    "LeftFoot",
    "LeftLowerLeg",
    "LeftUpperLeg",
    "RightFoot",
    "RightLowerLeg",
    "RightUpperLeg",
    "LeftHand",
    "LeftLowerArm",
    "LeftUpperArm",
    "RightHand",
    "RightLowerArm",
    "RightUpperArm",
}

local function removeChild(a1, a2) -- Line: 213; types: a1: userdata, a2: string
    local v1 = a1:FindFirstChild(a2)

    if v1 then
        v1:Destroy()
    end
end

local u34 = {
    Accessory = "Accessory",
    Animator = "Animator",
    Attachment = "Attachment",
    AnimationConstraint = "AnimationConstraint",
    BallSocketConstraint = "BallSocketConstraint",
    BodyColors = "BodyColors",
    Bone = "Bone",
    CharacterMesh = "CharacterMesh",
    Decal = "Decal",
    DigitsRigDescription = "DigitsRigDescription",
    FaceControls = "FaceControls",
    Humanoid = "Humanoid",
    HumanoidDescription = "HumanoidDescription",
    HumanoidRigDescription = "HumanoidRigDescription",
    MeshPart = "MeshPart",
    Motor6D = "Motor6D",
    NumberValue = "NumberValue",
    Pants = "Pants",
    Part = "Part",
    Shirt = "Shirt",
    ShirtGraphic = "ShirtGraphic",
    SpecialMesh = "SpecialMesh",
    StringValue = "StringValue",
    SurfaceAppearance = "SurfaceAppearance",
    Vector3Value = "Vector3Value",
    WrapTarget = "WrapTarget",
    Weld = "Weld",
    WrapLayer = "WrapLayer",
    WeldConstraint = "WeldConstraint",
    AccessoryWeld = "AccessoryWeld",
    PackageLink = "PackageLink",
    Folder = "Folder",
    RigidConstraint = "RigidConstraint",
    WrapTextureTransfer = "WrapTextureTransfer",
}

function disableScripts(a1) -- Line: 288; upvalues: disableScripts (val); types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("Script") then
            j.Disabled = true
            j.Parent = nil
        end

        disableScripts(j)
    end
end

function removeUI(a1) -- Line: 298; upvalues: removeUI (val); types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject")
            or j:IsA("ScreenGui")
            or j:IsA("BillboardGui")
            or j:IsA("AdGui")
            or j:IsA("SurfaceGui") then
            j.Parent = nil
        end

        removeUI(j)
    end
end

function removeInstancesStrict(a1)
    -- Line: 313
    -- upvalues: u34 (val), removeInstancesStrict (val)
    -- types: a1: userdata
    for i, j in a1:GetChildren() do
        if not u34[j.ClassName] then
            j.Parent = nil
        end

        removeInstancesStrict(j)
    end
end

return {
    getFaceControls = function(a1) -- Line: 23; types: a1: userdata
        if a1 == nil then
            return
        end

        return (a1:FindFirstChildWhichIsA("FaceControls", true))
    end,
    getNeck = function(a1, a2) -- Line: 30; types: a1: userdata, a2: userdata
        if a1 ~= nil and a2 ~= nil then
            local Descendants = a1:GetDescendants()

            for i, j in Descendants do
                if j:IsA("Motor6D") then
                    if j.Part1 ~= a2 and j.Name ~= "Neck" then
                        continue
                    end

                    return j
                end
            end

            local v1 = nil
            local v2 = nil

            for k, n in Descendants, v1, v2 do
                if n:IsA("AnimationConstraint") and n.Parent == a2 then
                    if n.Attachment0 ~= nil and n.Attachment0.Name == "NeckRigAttachment" then
                        return n
                    end

                    if n.Name == "Neck" then
                        return n
                    end
                end
            end

            return nil
        end

        return nil
    end,
    getHead = getHead,
    getAnimator = getAnimator,
    updateTransparency = function(a1, a2) -- Line: 162; upvalues: u11 (val), CollectionService (val); types: a1: userdata
        local v1 = a2

        for i, v in ipairs(a1:GetDescendants()) do
            if v:IsA("Decal") then
                v.Transparency = 0
            elseif not v:IsA("MeshPart") then
                if v:IsA("Part") then
                    if not v.Parent then
                        if table.find(u11, v.Name) then
                            v.Transparency = 0
                        end
                    elseif v.Parent:IsA("Accessory") or table.find(u11, v.Name) then
                        v.Transparency = 0
                    end

                    if CollectionService:HasTag(v, "__RBX__LOCKED_TRANSPARENT") then
                        v.Transparency = 1
                    end
                end
            elseif not v.Parent then
                if table.find(u11, v.Name) then
                    if table.find(v1, v.MeshId) then
                        v.Transparency = v1[v.MeshId]
                    else
                        v1[v.MeshId] = v.Transparency
                    end
                end
            elseif v.Parent:IsA("Accessory") or table.find(u11, v.Name) then
                if table.find(v1, v.MeshId) then
                    v.Transparency = v1[v.MeshId]
                else
                    v1[v.MeshId] = v.Transparency
                end
            end
        end
    end,
    shouldMarkCloneDirtyForDescendant = function(a1) -- Line: 191; upvalues: u5 (val)
        if not a1:IsA("MeshPart") and not a1:IsA("Part") and not a1:IsA("Decal") then
            if u5[a1.ClassName] then
                return true
            end

            return false
        end

        if a1.Transparency < 1 then
            return true
        end

        return false
    end,
    resetPartOrientation = function(a1) -- Line: 204; types: a1: userdata
        for i, v in ipairs(a1:GetDescendants()) do
            if v:IsA("Motor6D") then
                v.C0 = CFrame.new(v.C0.Position)
                v.C1 = CFrame.new(v.C1.Position)
            end
        end
    end,
    removeScripts = function(a1) -- Line: 219; types: a1: userdata
        local Animate = a1:FindFirstChild("Animate")

        if Animate then
            Animate:Destroy()
        end

        local Health = a1:FindFirstChild("Health")

        if Health then
            Health:Destroy()
        end

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BaseScript") then
                v:Destroy()
            end
        end
    end,
    removeTags = function(a1) -- Line: 230; upvalues: CollectionService (val); types: a1: userdata
        for i, v in ipairs((CollectionService:GetTags(a1))) do
            if v ~= "NoFace" then
                CollectionService:RemoveTag(a1, v)
            end
        end

        for i2, i3 in ipairs(a1:GetDescendants()) do
            for i4, j in ipairs((CollectionService:GetTags(i3))) do
                if j ~= "NoFace" then
                    CollectionService:RemoveTag(i3, j)
                end
            end
        end

        CollectionService:GetTags(a1)
    end,
    sanitizeCharacter = function(a1) -- Line: 322; upvalues: removeInstancesStrict (val); types: a1: userdata
        if not a1 then
            return
        end

        removeInstancesStrict(a1)
    end,
    isValidAvatar = function(a1) -- Line: 330; upvalues: getAnimator (val), getHead (val); types: a1: userdata
        if not getAnimator(a1, 10) or not getHead(a1) then
            return false
        end

        return true
    end,
    hasDynamicHead = function(a1) -- Line: 344; types: a1: userdata
        return (if a1 ~= nil then a1:FindFirstChildWhichIsA("FaceControls", true) else nil) ~= nil
    end,
}