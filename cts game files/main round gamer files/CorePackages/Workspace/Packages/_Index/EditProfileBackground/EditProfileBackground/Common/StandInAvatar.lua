-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.StandInAvatar
-- Decompile time: 6.25 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local Promise = require(Parent.Promise)
local Players = game:GetService("Players")
local u18 = Color3.fromRGB(163, 162, 165)
local u19 = nil

local function greyOut(a1) -- Line: 30; upvalues: u18 (val); types: a1: userdata
    for i, j in a1:GetDescendants() do
        if j:IsA("Decal") or j:IsA("SurfaceAppearance") then
            j:Destroy()
        elseif j:IsA("CharacterMesh") then
            j.BaseTextureId = 0
            j.OverlayTextureId = 0
        elseif j:IsA("SpecialMesh") then
            j.TextureId = ""
        elseif j:IsA("BasePart") then
            j.Material = Enum.Material.SmoothPlastic
            j.Color = u18

            if j:IsA("MeshPart") then
                pcall(function() -- Line: 44; upvalues: j (val)
                    j.TextureID = ""
                end)
            end
        end
    end

    a1.Name = "StandIn"
end

local function buildModel(a1, a2) -- Line: 53; upvalues: Players (val), greyOut (val); types: a1: userdata
    local v1 = Players:CreateHumanoidModelFromDescriptionAsync(a1, a2)
    a1:Destroy()
    greyOut(v1)

    return v1
end

local function buildStandIn() -- Line: 60; upvalues: Players (val), greyOut (val)
    local HumanoidDescription = Instance.new("HumanoidDescription")
    local v1 = Players:CreateHumanoidModelFromDescriptionAsync(HumanoidDescription, Enum.HumanoidRigType.R15)

    HumanoidDescription:Destroy()
    greyOut(v1)

    return v1
end

local function applyBodyPart(a1, a2, a3) -- Line: 64; types: a1: userdata, a2: number, a3: number
    if a2 ~= Enum.AvatarAssetType.Head.Value
        and a2 ~= Enum.AvatarAssetType.DynamicHead.Value then
        if a2 == Enum.AvatarAssetType.Torso.Value then
            a1.Torso = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.LeftArm.Value then
            a1.LeftArm = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.RightArm.Value then
            a1.RightArm = a3
            return true
        end

        if a2 == Enum.AvatarAssetType.LeftLeg.Value then
            a1.LeftLeg = a3
            return true
        end

        if a2 ~= Enum.AvatarAssetType.RightLeg.Value then
            return false
        end

        a1.RightLeg = a3

        return true
    end

    a1.Head = a3

    return true
end

local function pickScale(a1, a2) -- Line: 83; types: a1: number, a2: number?
    if a2 ~= nil and not ((math.abs(a1 - a2)) < 0.001) then
        return a2, true
    end

    return a1, false
end

local function describeBodyShape(a1) -- Line: 90; upvalues: applyBodyPart (val); types: a1: table
    local v1, v2
    local R6 = if a1.playerAvatarType ~= "R6" then
        Enum.HumanoidRigType.R15
    else
        Enum.HumanoidRigType.R6
    local HumanoidDescription = Instance.new("HumanoidDescription")
    local v3 = R6 == Enum.HumanoidRigType.R6

    if a1.assets then
        for i, j in a1.assets do
            if applyBodyPart(HumanoidDescription, j.assetType.id, j.id) then
                v3 = true
            end
        end
    end

    local scales = a1.scales or {}
    local v4 = table.create(6, false)
    local HeightScale = HumanoidDescription.HeightScale
    local height = scales.height

    if height == nil then
        v1 = HeightScale
        v2 = false
    elseif not ((math.abs(HeightScale - height)) < 0.001) then
        v1 = height
        v2 = true
    else
        v1 = HeightScale
        v2 = false
    end

    HumanoidDescription.HeightScale = v1
    v4[1] = v2
    local WidthScale = HumanoidDescription.WidthScale
    local width = scales.width

    if width == nil then
        v1 = WidthScale
        v2 = false
    elseif not ((math.abs(WidthScale - width)) < 0.001) then
        v1 = width
        v2 = true
    else
        v1 = WidthScale
        v2 = false
    end

    HumanoidDescription.WidthScale = v1
    v4[2] = v2
    local HeadScale = HumanoidDescription.HeadScale
    local head = scales.head

    if head == nil then
        v1 = HeadScale
        v2 = false
    elseif not ((math.abs(HeadScale - head)) < 0.001) then
        v1 = head
        v2 = true
    else
        v1 = HeadScale
        v2 = false
    end

    HumanoidDescription.HeadScale = v1
    v4[3] = v2
    local DepthScale = HumanoidDescription.DepthScale
    local depth = scales.depth

    if depth == nil then
        v1 = DepthScale
        v2 = false
    elseif not ((math.abs(DepthScale - depth)) < 0.001) then
        v1 = depth
        v2 = true
    else
        v1 = DepthScale
        v2 = false
    end

    HumanoidDescription.DepthScale = v1
    v4[4] = v2
    local ProportionScale = HumanoidDescription.ProportionScale
    local proportion = scales.proportion

    if proportion == nil then
        v1 = ProportionScale
        v2 = false
    elseif not ((math.abs(ProportionScale - proportion)) < 0.001) then
        v1 = proportion
        v2 = true
    else
        v1 = ProportionScale
        v2 = false
    end

    HumanoidDescription.ProportionScale = v1
    v4[5] = v2
    local BodyTypeScale = HumanoidDescription.BodyTypeScale
    local bodyType = scales.bodyType

    if bodyType == nil then
        v1 = BodyTypeScale
        v2 = false
    elseif not ((math.abs(BodyTypeScale - bodyType)) < 0.001) then
        v1 = bodyType
        v2 = true
    else
        v1 = BodyTypeScale
        v2 = false
    end

    HumanoidDescription.BodyTypeScale = v1
    v4[6] = v2

    if table.find(v4, true) then
        v3 = true
    end

    if v3 then
        return HumanoidDescription, R6
    end

    HumanoidDescription:Destroy()

    return nil, R6
end

local v1 = {}

local function getOrCreateTemplate() -- Line: 124; upvalues: u19 (ref), Promise (val), buildStandIn (val)
    if u19 then
        return u19
    end

    local u5 = Promise.new(function(a1, a2) -- Line: 129; upvalues: buildStandIn (upval)
        local success, err = pcall(buildStandIn)

        if success and err then
            a1(err)
            return
        end

        a2("StandInCreationFailed")
    end)
    u19 = u5

    u5:catch(function() -- Line: 138; upvalues: u19 (upval), u5 (val)
        if u19 == u5 then
            u19 = nil
        end
    end)

    return u5
end

function v1.prefetch() -- Line: 146; upvalues: getOrCreateTemplate (val)
    getOrCreateTemplate()
end

function v1.get() -- Line: 150; upvalues: getOrCreateTemplate (val)
    return getOrCreateTemplate():andThen(function(a1) -- Line: 151; types: a1: userdata
        return a1:Clone()
    end)
end

function v1.fromAppearance(a1)
    -- Line: 156
    -- upvalues: Promise (val), describeBodyShape (val), buildModel (val)
    -- types: a1: table
    return Promise.new(function(a1_2, a2)
        -- Line: 157
        -- upvalues: describeBodyShape (upval), a1 (val), buildModel (upval)
        -- types: a1_2: function, a2: function
        local v1, v2 = describeBodyShape(a1)

        if v1 == nil then
            a1_2(nil)
            return
        end

        local success, err = pcall(buildModel, v1, v2)

        if success and err then
            a1_2(err)
            return
        end

        a2("BodyShapeCreationFailed")
    end)
end

function v1._resetForTesting() -- Line: 172; upvalues: u19 (ref)
    u19 = nil
end

return v1