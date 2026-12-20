-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.createOutfitRequestFromAvatarState
-- Decompile time: 7.41 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)

local function toHex(a1) -- Line: 67; types: a1: userdata
    return "#" .. string.upper(a1:ToHex())
end

local function roundToEndpointIncrement(a1) -- Line: 73; types: a1: number
    return math.round(a1 * 100) / 100
end

local function toVector(a1, a2) -- Line: 77; types: a1: vector?, a2: vector
    if a1 ~= nil and a1 ~= a2 then
        return {X = a1.X, Y = a1.Y, Z = a1.Z}
    end

    return nil
end

local function addAsset(a1, a2, a3) -- Line: 84; types: a1: table, a2: number, a3: table?
    if a2 ~= 0 then
        table.insert(
            a1,
            {id = a2, meta = a3}
        )
    end
end

local function getDynamicHeadMeta(a1) -- Line: 91; types: a1: userdata
    local HeadShape = nil

    for i, j in a1:GetChildren() do
        if j:IsA("BodyPartDescription")
            and j.BodyPart == Enum.BodyPart.Head
            and j.HeadShape ~= ""
            and j.HeadShape ~= "Default" then
            HeadShape = j.HeadShape
        end
    end

    local success, err = pcall(function() -- Line: 101; upvalues: a1 (val)
        return a1.StaticFacialAnimation
    end)
    local v1 = if not success then nil else if err ~= true then nil else true

    if HeadShape == nil and v1 == nil then
        return nil
    end

    return {version = 1, headShape = HeadShape, staticFacialAnimation = v1}
end

local function getAccessoryMeta(a1) -- Line: 111
    local v1 = {version = 1, order = if not a1.IsLayered then nil else a1.Order}
    v1.puffiness = if not a1.IsLayered then nil else a1.Puffiness
    local Position = a1.Position
    v1.position = if Position == nil then
        nil
    else
        if Position ~= Vector3.new(0, 0, 0) then
            {X = Position.X, Y = Position.Y, Z = Position.Z}
        else
            nil
    local Rotation = a1.Rotation
    v1.rotation = if Rotation == nil then
        nil
    else
        if Rotation ~= Vector3.new(0, 0, 0) then
            {X = Rotation.X, Y = Rotation.Y, Z = Rotation.Z}
        else
            nil
    local Scale = a1.Scale
    v1.scale = if Scale == nil then
        nil
    else
        if Scale ~= Vector3.new(1, 1, 1) then
            {X = Scale.X, Y = Scale.Y, Z = Scale.Z}
        else
            nil

    if v1.order == nil
        and v1.puffiness == nil
        and v1.position == nil
        and v1.rotation == nil
        and v1.scale == nil then
        return nil
    end

    return v1
end

local function getAssets(a1) -- Line: 132; upvalues: getDynamicHeadMeta (val), getAccessoryMeta (val)
    local AssetId, AssetId_2, AssetId_3, v1
    local humanoidDescription = a1.humanoidDescription
    local v2 = {}
    local Head = humanoidDescription.Head
    local v3 = getDynamicHeadMeta(humanoidDescription)

    if Head ~= 0 then
        table.insert(
            v2,
            {id = Head, meta = v3}
        )
    end

    for i, j in {
        humanoidDescription.Torso,
        humanoidDescription.LeftArm,
        humanoidDescription.RightArm,
        humanoidDescription.LeftLeg,
        humanoidDescription.RightLeg,
        humanoidDescription.Face,
        humanoidDescription.Shirt,
        humanoidDescription.Pants,
        humanoidDescription.GraphicTShirt,
        humanoidDescription.IdleAnimation,
        humanoidDescription.WalkAnimation,
        humanoidDescription.RunAnimation,
        humanoidDescription.JumpAnimation,
        humanoidDescription.FallAnimation,
        humanoidDescription.ClimbAnimation,
        humanoidDescription.SwimAnimation,
        humanoidDescription.MoodAnimation,
    } do
        if j ~= 0 then
            table.insert(
                v2,
                {id = j}
            )
        end
    end

    for k, n in humanoidDescription:GetAccessories(true) do
        AssetId_3 = n.AssetId
        v1 = getAccessoryMeta(n)

        if AssetId_3 ~= 0 then
            table.insert(
                v2,
                {id = AssetId_3, meta = v1}
            )
        end
    end

    for m, i5 in humanoidDescription:GetChildren() do
        if i5:IsA("MakeupDescription") then
            AssetId = i5.AssetId
            v1 = {version = 1, order = i5.Order}

            if AssetId ~= 0 then
                table.insert(
                    v2,
                    {id = AssetId, meta = v1}
                )
            end
        elseif i5:IsA("AvatarEffectDescription") then
            AssetId_2 = i5.AssetId

            if AssetId_2 ~= 0 then
                table.insert(
                    v2,
                    {id = AssetId_2}
                )
            end
        end
    end

    local v4 = a1.gearId or 0

    if v4 ~= 0 then
        table.insert(
            v2,
            {id = v4}
        )
    end

    return v2
end

return function(a1, a2) -- Line: 178; upvalues: getAssets (val); types: a2: string
    local humanoidDescription = a1.humanoidDescription
    return {
        outfitDefinition = {
            updateOutfitModel = {
                name = a2,
                bodyColors = {
                    headColor = "#" .. string.upper(humanoidDescription.HeadColor:ToHex()),
                    torsoColor = "#" .. string.upper(humanoidDescription.TorsoColor:ToHex()),
                    rightArmColor = "#" .. string.upper(humanoidDescription.RightArmColor:ToHex()),
                    leftArmColor = "#" .. string.upper(humanoidDescription.LeftArmColor:ToHex()),
                    rightLegColor = "#" .. string.upper(humanoidDescription.RightLegColor:ToHex()),
                    leftLegColor = "#" .. string.upper(humanoidDescription.LeftLegColor:ToHex()),
                },
                assets = getAssets(a1),
                scale = {
                    height = math.round(humanoidDescription.HeightScale * 100) / 100,
                    width = math.round(humanoidDescription.WidthScale * 100) / 100,
                    head = math.round(humanoidDescription.HeadScale * 100) / 100,
                    depth = math.round(humanoidDescription.DepthScale * 100) / 100,
                    proportion = math.round(humanoidDescription.ProportionScale * 100) / 100,
                    bodyType = math.round(humanoidDescription.BodyTypeScale * 100) / 100,
                },
                playerAvatarType = if a1.rigType ~= Enum.HumanoidRigType.R6 then 3 else 1,
            },
        },
    }
end