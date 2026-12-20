-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.PreBuildFilters.AvatarSettings.createAvatarSettingsFilter
-- Decompile time: 10.89 ms

local v1
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local u22 = {}
u22[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6
u22[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15
local u27 = {}

for i, j in AvatarAssetTypeMappings.assetTypeToAccessoryType do
    u27[j] = i
end

local u38 = {
    Enum.AvatarAssetType.Hat,
    Enum.AvatarAssetType.HairAccessory,
    Enum.AvatarAssetType.FaceAccessory,
    Enum.AvatarAssetType.NeckAccessory,
    Enum.AvatarAssetType.ShoulderAccessory,
    Enum.AvatarAssetType.FrontAccessory,
    Enum.AvatarAssetType.BackAccessory,
    Enum.AvatarAssetType.WaistAccessory,
}
local u47 = {
    Enum.AvatarAssetType.TShirtAccessory,
    Enum.AvatarAssetType.ShirtAccessory,
    Enum.AvatarAssetType.PantsAccessory,
    Enum.AvatarAssetType.DressSkirtAccessory,
    Enum.AvatarAssetType.JacketAccessory,
    Enum.AvatarAssetType.SweaterAccessory,
    Enum.AvatarAssetType.LeftShoeAccessory,
    Enum.AvatarAssetType.RightShoeAccessory,
    Enum.AvatarAssetType.ShortsAccessory,
}
local u57 = {
    [Enum.AvatarAssetType.TShirtAccessory] = "Tops",
    [Enum.AvatarAssetType.ShirtAccessory] = "Tops",
    [Enum.AvatarAssetType.PantsAccessory] = "Bottoms",
    [Enum.AvatarAssetType.ShortsAccessory] = "Bottoms",
    [Enum.AvatarAssetType.DressSkirtAccessory] = "Bottoms",
    [Enum.AvatarAssetType.JacketAccessory] = "Outerwear",
    [Enum.AvatarAssetType.SweaterAccessory] = "Outerwear",
    [Enum.AvatarAssetType.LeftShoeAccessory] = "LeftShoes",
    [Enum.AvatarAssetType.RightShoeAccessory] = "RightShoes",
}
local u76 = {
    Tops = 7,
    Bottoms = 6,
    Outerwear = 8,
    LeftShoes = 5,
    RightShoes = 5,
}
local u77 = {}

u77[Enum.AvatarAssetType.Head] = function(a1, a2) -- Line: 80
    a1.Head = a2
end

u77[Enum.AvatarAssetType.Torso] = function(a1, a2) -- Line: 83
    a1.Torso = a2
end

u77[Enum.AvatarAssetType.LeftArm] = function(a1, a2) -- Line: 86
    a1.LeftArm = a2
end

u77[Enum.AvatarAssetType.RightArm] = function(a1, a2) -- Line: 89
    a1.RightArm = a2
end

u77[Enum.AvatarAssetType.LeftLeg] = function(a1, a2) -- Line: 92
    a1.LeftLeg = a2
end

u77[Enum.AvatarAssetType.RightLeg] = function(a1, a2) -- Line: 95
    a1.RightLeg = a2
end

u77[Enum.AvatarAssetType.Shirt] = function(a1, a2) -- Line: 98
    a1.Shirt = a2
end

u77[Enum.AvatarAssetType.Pants] = function(a1, a2) -- Line: 101
    a1.Pants = a2
end

u77[Enum.AvatarAssetType.TShirt] = function(a1, a2) -- Line: 104
    a1.GraphicTShirt = a2
end

local function applyDescriptionPropertyOverrides(a1, a2)
    -- Line: 109
    -- upvalues: u77 (val)
    -- types: a1: userdata, a2: table
    local v1

    for i, j in a2 do
        v1 = u77[i]

        if v1 then
            v1(a1, j)
        end
    end
end

local function clearAnimationPacks(a1) -- Line: 121; types: a1: userdata
    a1.RunAnimation = 0
    a1.WalkAnimation = 0
    a1.FallAnimation = 0
    a1.JumpAnimation = 0
    a1.IdleAnimation = 0
    a1.SwimAnimation = 0
    a1.ClimbAnimation = 0
end

local function applyAccessoryOverrides(a1, a2, a3)
    -- Line: 132
    -- upvalues: u27 (val), u57 (val), u38 (val), AvatarAssetTypeMappings (val), u47 (val), u76 (val)
    -- types: a1: userdata, a2: table, a3: boolean
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = false
    local v7, v8 = a2, a3

    for i, j in a1:GetAccessories(true) do
        v1 = u27[j.AccessoryType]
        v2 = false

        if v1 ~= nil then
            v2 = false

            if v7[v1] ~= nil then
                v2 = v8 or u57[v1] == nil
            end
        end

        if j.AssetId == 0 then
            v6 = true
        elseif not v2 then
            table.insert(v5, j)
        else
            v6 = true
        end
    end

    for k, n in u38 do
        v1 = v7[n]

        if v1 and v1 > 0 then
            v6 = true
            table.insert(
                v5,
                {
                    IsLayered = false,
                    AssetId = v1,
                    AccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType[n],
                }
            )
        end
    end

    local v9 = {}

    for m, i5 in if not v8 then {} else u47 do
        v3 = v7[i5]
        v4 = u57[i5]

        if v3 and v3 > 0 and not v9[v4] then
            v6 = true
            v9[v4] = true

            table.insert(
                v5,
                {
                    IsLayered = true,
                    Puffiness = 1,
                    AssetId = v3,
                    AccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType[i5],
                    Order = u76[v4],
                }
            )
        end
    end

    if v6 then
        v10:SetAccessories(v5, true)
    end
end

local function clampScales(a1, a2) -- Line: 191; types: a1: userdata
    local function clamp(a1, a2) -- Line: 192; types: a1: number, a2: userdata
        return (math.clamp(a1, a2.Min, a2.Max))
    end

    local HeightScale = a1.HeightScale
    local height = a2.height
    a1.HeightScale = math.clamp(HeightScale, height.Min, height.Max)
    local WidthScale = a1.WidthScale
    local width = a2.width
    a1.WidthScale = math.clamp(WidthScale, width.Min, width.Max)
    local HeadScale = a1.HeadScale
    local head = a2.head
    a1.HeadScale = math.clamp(HeadScale, head.Min, head.Max)
    local BodyTypeScale = a1.BodyTypeScale
    local bodyType = a2.bodyType
    a1.BodyTypeScale = math.clamp(BodyTypeScale, bodyType.Min, bodyType.Max)
    local ProportionScale = a1.ProportionScale
    local proportion = a2.proportion
    a1.ProportionScale = math.clamp(ProportionScale, proportion.Min, proportion.Max)
end

return function(a1) -- Line: 203; upvalues: u22 (val), u77 (val), applyAccessoryOverrides (val), clampScales (val)
    local u5 = if not a1.avatarType then nil else u22[a1.avatarType]
    local animationPacksMode = a1.animationPacksMode
    local u13 = false

    if animationPacksMode ~= nil then
        u13 = true

        if animationPacksMode ~= Enum.AvatarSettingsAnimationPacksMode.StandardR15 then
            u13 = animationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6
        end
    end

    return function(a1_2)
        -- Line: 213
        -- upvalues: u5 (val), a1 (val), u77 (upval), applyAccessoryOverrides (upval), clampScales (upval), u13 (val)
        local v1
        local rigType = u5 or a1_2.rigType
        local humanoidDescription = a1_2.humanoidDescription
        local v2 = rigType == Enum.HumanoidRigType.R15

        for i, j in a1.assetOverrides do
            v1 = u77[i]

            if v1 then
                v1(humanoidDescription, j)
            end
        end

        applyAccessoryOverrides(humanoidDescription, a1.assetOverrides, v2)

        if a1.scaleLimits then
            clampScales(humanoidDescription, a1.scaleLimits)
        end

        if v2 and u13 then
            humanoidDescription.RunAnimation = 0
            humanoidDescription.WalkAnimation = 0
            humanoidDescription.FallAnimation = 0
            humanoidDescription.JumpAnimation = 0
            humanoidDescription.IdleAnimation = 0
            humanoidDescription.SwimAnimation = 0
            humanoidDescription.ClimbAnimation = 0
        end

        return {humanoidDescription = humanoidDescription, rigType = rigType, gearId = a1_2.gearId}
    end
end