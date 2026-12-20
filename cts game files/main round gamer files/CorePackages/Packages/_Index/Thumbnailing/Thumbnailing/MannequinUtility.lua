-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.MannequinUtility
-- Decompile time: 7.32 ms

local v1, v2
local u0 = {}
local InsertService = game:GetService("InsertService")
local u6 = {R6 = true, R15 = true, R15ArtistIntent = true}
u0.CharacterPartNames = {
    R6 = {
        HumanoidRootPart = true,
        Head = true,
        Torso = true,
        ["Left Arm"] = true,
        ["Left Leg"] = true,
        ["Right Arm"] = true,
        ["Right Leg"] = true,
        CharacterMesh = true,
    },
    R15 = {
        HumanoidRootPart = true,
        Head = true,
        UpperTorso = true,
        LowerTorso = true,
        LeftUpperLeg = true,
        LeftLowerLeg = true,
        LeftFoot = true,
        RightUpperLeg = true,
        RightLowerLeg = true,
        RightFoot = true,
        LeftUpperArm = true,
        LeftLowerArm = true,
        LeftHand = true,
        RightUpperArm = true,
        RightLowerArm = true,
        RightHand = true,
    },
}
u0.R15PartNameToEnum = {
    Head = Enum.BodyPartR15.Head,
    UpperTorso = Enum.BodyPartR15.UpperTorso,
    LowerTorso = Enum.BodyPartR15.LowerTorso,
    LeftUpperLeg = Enum.BodyPartR15.LeftUpperLeg,
    LeftLowerLeg = Enum.BodyPartR15.LeftLowerLeg,
    LeftFoot = Enum.BodyPartR15.LeftFoot,
    RightUpperLeg = Enum.BodyPartR15.RightUpperLeg,
    RightLowerLeg = Enum.BodyPartR15.RightLowerLeg,
    RightFoot = Enum.BodyPartR15.RightFoot,
    LeftUpperArm = Enum.BodyPartR15.LeftUpperArm,
    LeftLowerArm = Enum.BodyPartR15.LeftLowerArm,
    LeftHand = Enum.BodyPartR15.LeftHand,
    RightUpperArm = Enum.BodyPartR15.RightUpperArm,
    RightLowerArm = Enum.BodyPartR15.RightLowerArm,
    RightHand = Enum.BodyPartR15.RightHand,
}
u0.CharacterPartNames.All = {}

for k, v in pairs(u0.CharacterPartNames.R6) do
    u0.CharacterPartNames.All[k] = true
end

for k2, i in pairs(u0.CharacterPartNames.R15) do
    u0.CharacterPartNames.All[k2] = true
end

local function loadMannequin(a1, a2) -- Line: 95; upvalues: InsertService (val); types: a2: boolean?
    if a2 == nil then
        a2 = true
    end

    local v1 = InsertService:LoadLocalAsset(a1)
    local Humanoid = v1:FindFirstChild("Humanoid")

    assert(Humanoid, "Assert Humanoid is not nil to silence type checker")

    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    if a2 then
        v1.Parent = workspace
    end

    return v1
end

function u0.LoadR15Mannequin(a1) -- Line: 112; upvalues: InsertService (val); types: a1: boolean?
    local v1 = a1

    if v1 == nil then
        v1 = true
    end

    local v2 = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15.rbxm")
    local Humanoid = v2:FindFirstChild("Humanoid")

    assert(Humanoid, "Assert Humanoid is not nil to silence type checker")

    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    if v1 then
        v2.Parent = workspace
    end

    return v2
end

function u0.LoadR6Mannequin(a1) -- Line: 116; upvalues: InsertService (val); types: a1: boolean?
    local v1 = a1

    if v1 == nil then
        v1 = true
    end

    local v2 = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R6.rbxm")
    local Humanoid = v2:FindFirstChild("Humanoid")

    assert(Humanoid, "Assert Humanoid is not nil to silence type checker")

    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    if v1 then
        v2.Parent = workspace
    end

    return v2
end

function u0.LoadRthroMannequin(a1) -- Line: 120; upvalues: InsertService (val); types: a1: boolean?
    local v1 = a1

    if v1 == nil then
        v1 = true
    end

    local v2 = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/Rthro.rbxm")
    local Humanoid = v2:FindFirstChild("Humanoid")

    assert(Humanoid, "Assert Humanoid is not nil to silence type checker")

    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    if v1 then
        v2.Parent = workspace
    end

    return v2
end

function u0.LoadR15PlusMannequin(a1) -- Line: 124; upvalues: InsertService (val); types: a1: boolean?
    local v1, v2

    if game:GetEngineFeature("R15PlusMannequinContent") then
        v2 = a1

        if v2 == nil then
            v2 = true
        end

        v1 = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15-plus.rbxm")
        local Humanoid = v1:FindFirstChild("Humanoid")

        assert(Humanoid, "Assert Humanoid is not nil to silence type checker")

        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

        if v2 then
            v1.Parent = workspace
        end

        return v1
    end

    v2 = a1

    if v2 == nil then
        v2 = true
    end

    v1 = InsertService:LoadLocalAsset("rbxasset://models/Thumbnails/Mannequins/R15.rbxm")
    local Humanoid_2 = v1:FindFirstChild("Humanoid")

    assert(Humanoid_2, "Assert Humanoid is not nil to silence type checker")

    Humanoid_2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    if v2 then
        v1.Parent = workspace
    end

    return v1
end

function u0.LoadMannequinForScaleType(a1, a2) -- Line: 131; upvalues: u0 (val); types: a2: boolean?
    if a1 == "Classic" then
        return u0.LoadR15Mannequin(a2)
    end

    return u0.LoadRthroMannequin(a2)
end

function u0.AssertObjectsFormat(a1) -- Line: 144; upvalues: u6 (val), u0 (val); types: a1: table
    local v1 = false
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        assert(j:IsA("Folder"), "object should always be a Folder")

        if u6[j.Name] then
            v1 = true

            for k, n in j:GetChildren() do
                assert(u0.CharacterPartNames.All[n.Name], (string.format("Name of %s of Folder %s does not exist in CharacterParts", n.Name, j.Name)))
            end
        end
    end

    assert(v1, "objects does not have at least one of R15ArtistIntent, R15, and R6 folders")
end

function u0.CreateBodyPartMannequin(a1, a2) -- Line: 175; upvalues: u0 (val); types: a1: table, a2: boolean?
    local AvatarPartScaleType, v1
    local v2 = false
    local v3 = false
    local Value = "Classic"

    u0.AssertObjectsFormat(a1)

    for i, j in a1 do
        if j.Name ~= "R15" and j.Name ~= "R15ArtistIntent" then
            continue
        end

        v2 = true
        AvatarPartScaleType = j:FindFirstChild("AvatarPartScaleType", true)

        if not AvatarPartScaleType then
            break
        end

        Value = AvatarPartScaleType.Value
        break
    end

    for k, n in a1 do
        if n.Name == "R15ArtistIntent" then
            v3 = true
            break
        end
    end

    local Humanoid = (if not v2 then u0.LoadR6Mannequin(a2) else u0.LoadMannequinForScaleType(Value, a2)):FindFirstChildOfClass("Humanoid")
    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    local BodyTypeScale = Humanoid:FindFirstChild("BodyTypeScale")

    if BodyTypeScale == nil then
        BodyTypeScale = Instance.new("NumberValue")
        BodyTypeScale.Name = "BodyTypeScale"
        BodyTypeScale.Value = 0
        BodyTypeScale.Parent = Humanoid
    end

    local BodyProportionScale = Humanoid:FindFirstChild("BodyProportionScale")

    if BodyProportionScale == nil then
        BodyProportionScale = Instance.new("NumberValue")
        BodyProportionScale.Name = "BodyProportionScale"
        BodyProportionScale.Value = 0
        BodyProportionScale.Parent = Humanoid
    end

    if Value == "ProportionsNormal" then
        BodyTypeScale.Value = 1
        BodyProportionScale.Value = 0
    elseif Value == "ProportionsSlender" then
        BodyTypeScale.Value = 1
        BodyProportionScale.Value = 1
    end

    return v2, v3, v1
end

function u0.SetupBodyPartMannequin(a1, a2, a3, a4, a5)
    -- Line: 257
    -- upvalues: u0 (val)
    -- types: a1: boolean, a2: boolean, a3: userdata, a4: table, a5: string?
    u0.AssertObjectsFormat(a4)

    local u101 = false

    if a5 then
        game:GetObjects(a5)[1].Parent = a3
    end

    local function addFolderChildren(a1, a2, a3_2)
        -- Line: 272
        -- upvalues: u101 (ref), a3 (val), u0 (upval)
        -- types: a1: userdata, a2: table, a3_2: table
        local Name

        for k, v in pairs(a1:GetChildren()) do
            assert(v:IsA("BasePart"), "Only BaseParts should be in Folders")

            if string.find(v.Name, "Right") then
                u101 = true
            end

            ;(a3:FindFirstChild("Humanoid")):ReplaceBodyPartR15(u0.R15PartNameToEnum[v.Name], v)

            Name = v.Name
            table.insert(v1, Name)
            table.insert(v2, v)
        end
    end

    local v1 = "R15"

    if a1 and a2 then
        v1 = "R15ArtistIntent"
    end

    local v2 = {}
    local v3 = {}
    local v4 = a1

    for k, v in pairs(a4) do
        if not v4 then
            if v4 then
                if not string.find(v.Name, "R15") then
                    v.Parent = a3
                end
            elseif v.Name == "R6" then
                addFolderChildren(v, v3, v2)
            elseif not string.find(v.Name, "R15") then
                v.Parent = a3
            end
        elseif v.Name == v1 then
            addFolderChildren(v, v3, v2)
        elseif v4 then
            if not string.find(v.Name, "R15") then
                v.Parent = a3
            end
        elseif v.Name == "R6" then
            addFolderChildren(v, v3, v2)
        elseif not string.find(v.Name, "R15") then
            v.Parent = a3
        end
    end

    if v4 then
        local HumanoidRootPart = a3:FindFirstChild("HumanoidRootPart")
        a3.PrimaryPart = HumanoidRootPart
        HumanoidRootPart.CFrame = (CFrame.new((Vector3.new(0, 5, 0))))
            * CFrame.Angles(0, 3.141592653589793, 0)
        HumanoidRootPart.Anchored = true

        a3:FindFirstChildOfClass("Humanoid"):BuildRigFromAttachments()
    end

    local v5 = u101

    return v5, v3
end

function u0.CreateHeadModel(a1) -- Line: 322; types: a1: userdata
    local Model = Instance.new("Model")
    a1.Name = "Head"
    a1.Parent = Model
    local Humanoid = Instance.new("Humanoid")
    Humanoid.RigType = Enum.HumanoidRigType.R15
    Humanoid.Parent = Model
    Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

    return Model
end

return u0