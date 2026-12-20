-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.PreBuildFilters.ExperienceAvatarSupport.createExperienceAvatarSupportFilter
-- Decompile time: 6.73 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local function supportsStaticFacialAnimation() -- Line: 15
    return game:GetEngineFeature("EnableFacsDisableOverride2")
end

local u23 = {
    [Enum.AccessoryType.TShirt] = true,
    [Enum.AccessoryType.Shirt] = true,
    [Enum.AccessoryType.Pants] = true,
    [Enum.AccessoryType.Shorts] = true,
    [Enum.AccessoryType.DressSkirt] = true,
    [Enum.AccessoryType.Jacket] = true,
    [Enum.AccessoryType.Sweater] = true,
    [Enum.AccessoryType.LeftShoe] = true,
    [Enum.AccessoryType.RightShoe] = true,
}

local function withoutAmbiguousHeads(a1) -- Line: 36; types: a1: table
    if table.find(a1, Enum.AvatarAssetType.DynamicHead) ~= nil then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        if j ~= Enum.AvatarAssetType.Head then
            table.insert(v1, j)
        end
    end

    return v1
end

local function removeUnobserved(a1, a2)
    -- Line: 50
    -- upvalues: HumanoidDescriptionAssets (val), withoutAmbiguousHeads (val), u23 (val)
    -- types: a1: userdata
    local v1, v2

    if a2.unobservedAssetTypes and #a2.unobservedAssetTypes > 0 then
        HumanoidDescriptionAssets.clearAssetTypes(a1, (withoutAmbiguousHeads(a2.unobservedAssetTypes)))
    end

    if a2.isLayeredClothingObserved ~= false then
        v2, v1 = a2, a1
    else
        local v3 = {}
        v1, v2 = a1, a2

        for i, j in HumanoidDescriptionAssets.getAccessories(a1) do
            if not j.IsLayered or not u23[j.AccessoryType] then
                table.insert(v3, j)
            end
        end

        v1:SetAccessories(v3, true)
    end

    if v2.isFacialAnimationObserved == false and game:GetEngineFeature("EnableFacsDisableOverride2") then
        v1.StaticFacialAnimation = true
    end
end

return function(a1) -- Line: 70; upvalues: removeUnobserved (val)
    return function(a1_2) -- Line: 71; upvalues: a1 (val), removeUnobserved (upval)
        if a1 then
            removeUnobserved(a1_2.humanoidDescription, a1)
        end

        local v1 = {humanoidDescription = a1_2.humanoidDescription}
        local forcedRigType = if not a1 then
            a1_2.rigType
        else
            if not a1.forcedRigType then a1_2.rigType else a1.forcedRigType
        v1.rigType = forcedRigType
        v1.gearId = a1_2.gearId

        return v1
    end
end