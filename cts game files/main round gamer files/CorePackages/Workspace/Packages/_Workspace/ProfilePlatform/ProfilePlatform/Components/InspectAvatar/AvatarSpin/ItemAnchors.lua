-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.ItemAnchors
-- Decompile time: 23.92 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(Parent.AvatarExperienceInspectAndBuy)
require(ProfilePlatform.Common.Types)

local function facing(a1, a2, a3, a4) -- Line: 50; types: a1: vector?, a2: number, a3: number, a4: number?
    return {normal = a1, fullDegrees = a2, zeroDegrees = a3, weight = a4 or 1}
end

local u14 = {normal = Vector3.new(0, 0, -1), fullDegrees = 55, zeroDegrees = 86, weight = 1}
local u15 = {normal = Vector3.new(0, 0, 1), fullDegrees = 55, zeroDegrees = 86, weight = 1}
local u16 = {fullDegrees = 0, zeroDegrees = 180, weight = 1}
local u17 = {FaceFrontAttachment = {u14}}
u17.FaceCenterAttachment = {u14}
u17.NeckAttachment = {u14}
u17.BodyFrontAttachment = {u14}
u17.WaistFrontAttachment = {u14}
u17.LeftCollarAttachment = {u14}
u17.RightCollarAttachment = {u14}
u17.BodyBackAttachment = {{normal = Vector3.new(0, 0, 1), fullDegrees = 65, zeroDegrees = 100, weight = 1}}
u17.WaistBackAttachment = {{normal = Vector3.new(0, 0, 1), fullDegrees = 65, zeroDegrees = 100, weight = 1}}
u17.LeftShoulderAttachment = {
    {normal = Vector3.new(-1, 0, 0), fullDegrees = 65, zeroDegrees = 100, weight = 1},
    {normal = Vector3.new(0, 0, -1), fullDegrees = 35, zeroDegrees = 75, weight = 0.85},
}
u17.RightShoulderAttachment = {
    {normal = Vector3.new(1, 0, 0), fullDegrees = 65, zeroDegrees = 100, weight = 1},
    {normal = Vector3.new(0, 0, -1), fullDegrees = 35, zeroDegrees = 75, weight = 0.85},
}
local u42 = {
    TShirt = Enum.AvatarAssetType.TShirt.Value,
    Shirt = Enum.AvatarAssetType.Shirt.Value,
    Pants = Enum.AvatarAssetType.Pants.Value,
    Head = Enum.AvatarAssetType.Head.Value,
    Face = Enum.AvatarAssetType.Face.Value,
    DynamicHead = Enum.AvatarAssetType.DynamicHead.Value,
    Gear = Enum.AvatarAssetType.Gear.Value,
}
local u57 = {
    [u42.TShirt] = "GraphicTShirt",
    [u42.Shirt] = "Shirt",
    [u42.Pants] = "Pants",
    [u42.Head] = "Head",
    [u42.DynamicHead] = "Head",
    [u42.Face] = "Face",
}
local u70 = {
    head = {"Head"},
    torso = {"UpperTorso", "Torso"},
    legs = {"LeftUpperLeg", "Left Leg"},
    leftFoot = {"LeftFoot", "Left Leg"},
    rightFoot = {"RightFoot", "Right Leg"},
}
local u85 = {
    torso = {
        UpperTorso = true,
        LowerTorso = true,
        LeftUpperArm = true,
        LeftLowerArm = true,
        LeftHand = true,
        RightUpperArm = true,
        RightLowerArm = true,
        RightHand = true,
        Torso = true,
        ["Left Arm"] = true,
        ["Right Arm"] = true,
    },
    legs = {
        LowerTorso = true,
        LeftUpperLeg = true,
        LeftLowerLeg = true,
        LeftFoot = true,
        RightUpperLeg = true,
        RightLowerLeg = true,
        RightFoot = true,
        ["Left Leg"] = true,
        ["Right Leg"] = true,
    },
}
local u108 = {UpperTorso = true, Torso = true}

local function markFrontOnly(a1) -- Line: 139; types: a1: table
    for i, j in a1 do
        j.frontOnly = true
    end

    return a1
end

local function findBodyPart(a1, a2) -- Line: 146; upvalues: u70 (val); types: a1: userdata, a2: string
    local v1

    for i, j in u70[a2] do
        v1 = a1:FindFirstChild(j)

        if v1 and v1:IsA("BasePart") then
            return v1
        end
    end

    return nil
end

local function surfaceAnchors(a1, a2, a3, a4) -- Line: 156; types: a1: userdata, a2: table, a3: userdata, a4: table?
    local normal
    local v1 = {}

    for i, j in a2 do
        normal = j.normal
        table.insert(
            v1,
            {
                part = a1,
                offset = Vector3.new(0, 0, normal.Z * (a1.Size.Z / 2 + 0.05)),
                normal = normal,
                fullDegrees = j.fullDegrees,
                zeroDegrees = j.zeroDegrees,
                weight = j.weight,
                target = a3,
                covers = a4,
            }
        )
    end

    return v1
end

local function regionAnchors(a1, a2, a3, a4, a5)
    -- Line: 180
    -- upvalues: findBodyPart (val), surfaceAnchors (val), u85 (val)
    -- types: a1: userdata, a2: string, a3: table, a4: userdata?, a5: table?
    local v1 = findBodyPart(a1, a2)

    if not v1 then
        return {}
    end

    return (surfaceAnchors(v1, a3, a4 or v1, a5 or u85[a2]))
end

local u114 = {
    [Enum.AccessoryType.Jacket] = "torso",
    [Enum.AccessoryType.Sweater] = "torso",
    [Enum.AccessoryType.TShirt] = "torso",
    [Enum.AccessoryType.Shirt] = "torso",
    [Enum.AccessoryType.Pants] = "legs",
    [Enum.AccessoryType.Shorts] = "legs",
    [Enum.AccessoryType.DressSkirt] = "legs",
    [Enum.AccessoryType.LeftShoe] = "leftFoot",
    [Enum.AccessoryType.RightShoe] = "rightFoot",
    [Enum.AccessoryType.Eyebrow] = "head",
    [Enum.AccessoryType.Eyelash] = "head",
}
local u137 = {
    [Enum.AccessoryType.TShirt] = {UpperTorso = true, LowerTorso = true, LeftUpperArm = true, RightUpperArm = true},
}

local function accessoryAnchors(a1, a2)
    -- Line: 212
    -- upvalues: u114 (val), u14 (val), findBodyPart (val), surfaceAnchors (val), u85 (val), u137 (val), u15 (val)
    -- upvalues: u17 (val), u16 (val)
    -- types: a1: userdata, a2: userdata
    local Handle = a2:FindFirstChild("Handle")

    if Handle and Handle:IsA("BasePart") then
        if Handle:FindFirstChildWhichIsA("WrapLayer") and a2:IsA("Accessory") then
            local v1 = u114[a2.AccessoryType]

            if v1 then
                local v2

                if v1 == "head" then
                    local v3 = findBodyPart(a1, v1)

                    for i, j in if v3 then surfaceAnchors(
                        v3,
                        {u14},
                        a2 or v3,
                        u85[v1]
                    ) else {} do
                        j.frontOnly = true
                    end

                    return v2
                end

                v2 = u137[a2.AccessoryType]
                local v4 = findBodyPart(a1, v1)

                if not v4 then
                    return {}
                end

                return (surfaceAnchors(
                    v4,
                    {u14, u15},
                    a2 or v4,
                    v2 or u85[v1]
                ))
            end
        end

        local Attachment = Handle:FindFirstChildWhichIsA("Attachment")
        local v5 = (if not Attachment then nil else u17[Attachment.Name]) or {u16}
        local SpecialMesh = Handle:FindFirstChildWhichIsA("SpecialMesh")
        local Offset = if not SpecialMesh then Vector3.new(0, 0, 0) else SpecialMesh.Offset
        local v6 = {}

        for k, n in v5 do
            table.insert(
                v6,
                {
                    part = Handle,
                    offset = Offset,
                    normal = n.normal,
                    fullDegrees = n.fullDegrees,
                    zeroDegrees = n.zeroDegrees,
                    weight = n.weight,
                    target = a2,
                }
            )
        end

        return v6
    end

    return {}
end

local u140 = {}

function u140.findAppliedAccessory(a1, a2) -- Line: 255; types: a1: userdata, a2: number
    local err, success
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription")

    if not HumanoidDescription then
        return nil
    end

    for i, j in HumanoidDescription:GetChildren() do
        if j:IsA("AccessoryDescription") and j.AssetId == a2 then
            success, err = pcall(function() -- Line: 264; upvalues: j (val)
                return j:GetAppliedInstance()
            end)

            if success and err then
                return err
            end
        end
    end

    return nil
end

local function anchorsForAsset(a1, a2, a3, a4)
    -- Line: 275
    -- upvalues: accessoryAnchors (val), u42 (val), u14 (val), u15 (val), findBodyPart (val), surfaceAnchors (val)
    -- upvalues: u85 (val), u108 (val), u16 (val)
    -- types: a1: userdata, a2: number, a3: number?, a4: function
    local v1, v2
    local v3 = a4(a2)

    if v3 then
        return (accessoryAnchors(a1, v3))
    end

    if a3 == u42.Shirt then
        v2 = findBodyPart(a1, "torso")

        if not v2 then
            return {}
        end

        return (surfaceAnchors(
            v2,
            {u14, u15},
            v2,
            u85.torso
        ))
    end

    if a3 == u42.TShirt then
        local v4 = findBodyPart(a1, "torso")

        for k, n in if v4 then surfaceAnchors(
            v4,
            {u14},
            v4,
            u108 or u85.torso
        ) else {} do
            n.frontOnly = true
        end

        return v1
    end

    if a3 == u42.Pants then
        v2 = findBodyPart(a1, "legs")

        if not v2 then
            return {}
        end

        return (surfaceAnchors(
            v2,
            {u14, u15},
            v2,
            u85.legs
        ))
    end

    if a3 == u42.Face then
        v2 = findBodyPart(a1, "head")

        for i, j in if v2 then surfaceAnchors(
            v2,
            {u14},
            v2,
            u85.head
        ) else {} do
            j.frontOnly = true
        end

        return v1
    end

    if a3 ~= u42.Head and a3 ~= u42.DynamicHead then
        if a3 == u42.Gear then
            local Tool = a1:FindFirstChildOfClass("Tool")
            local Handle = Tool and Tool:FindFirstChild("Handle")

            if Tool and Handle and Handle:IsA("BasePart") then
                return {
                    {
                        offset = Vector3.new(0, 0, 0),
                        weight = 1,
                        part = Handle,
                        fullDegrees = u16.fullDegrees,
                        zeroDegrees = u16.zeroDegrees,
                        target = Tool,
                    },
                }
            end
        end

        return {}
    end

    v2 = findBodyPart(a1, "head")

    if not v2 then
        return {}
    end

    return (surfaceAnchors(
        v2,
        {u14},
        v2,
        u85.head
    ))
end

local function isBundlePartWorn(a1, a2, a3)
    -- Line: 317
    -- upvalues: u57 (val)
    -- types: a1: userdata, a2: number, a3: number?
    if not (if not a3 then nil else u57[a3]) then
        return true
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription")
    local v1 = false

    if HumanoidDescription ~= nil then
        local v2
        v1 = HumanoidDescription[v2] == a2
    end

    return v1
end

function u140.resolve(a1, a2, a3)
    -- Line: 327
    -- upvalues: u140 (val), u57 (val), anchorsForAsset (val)
    -- types: a1: userdata, a2: table, a3: function?
    local Humanoid, HumanoidDescription, id, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = a3
        or function(a1_2) -- Line: 333; upvalues: u140 (upval), a1 (val); types: a1_2: number
            return u140.findAppliedAccessory(a1, a1_2)
        end
    local v11 = {}
    local v12 = nil
    local v13 = nil

    for i, j in a2, v12, v13 do
        id = j.id
        v1 = tonumber(id)

        if id and v1 then
            v2 = {}

            if j.itemType ~= "Bundle" then
                v2 = anchorsForAsset(a1, v1, tonumber(j.itemSubType), v10)
            else
                v3 = j.assetsInBundle or {}
                v4 = nil
                v5 = nil

                for k, n in v3, v4, v5 do
                    v6 = tonumber(n.id)
                    v7 = tonumber(n.assetType)

                    if v6 then
                        v9 = if not v7 then nil else u57[v7]

                        if v9 then
                            Humanoid = a1:FindFirstChildOfClass("Humanoid")
                            HumanoidDescription = Humanoid
                                and Humanoid:FindFirstChildOfClass("HumanoidDescription")
                            v8 = false

                            if HumanoidDescription ~= nil then
                                v8 = HumanoidDescription[v9] == v6
                            end
                        else
                            v8 = true
                        end

                        if v8 then
                            for m, i5 in anchorsForAsset(a1, v6, v7, v10) do
                                table.insert(v2, i5)
                            end
                        end
                    end
                end
            end

            if #v2 > 0 then
                table.insert(
                    v11,
                    {itemId = id, anchors = v2}
                )
            end
        end
    end

    return v11
end

return u140