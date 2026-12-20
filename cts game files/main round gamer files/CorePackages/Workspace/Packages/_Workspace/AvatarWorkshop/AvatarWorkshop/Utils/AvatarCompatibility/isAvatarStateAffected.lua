-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.AvatarCompatibility.isAvatarStateAffected
-- Decompile time: 4.84 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local getEquippedAssetIdsOfTypes = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local u21 = {
    Enum.AvatarAssetType.Head,
    Enum.AvatarAssetType.Face,
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg,
    Enum.AvatarAssetType.Shirt,
    Enum.AvatarAssetType.Pants,
    Enum.AvatarAssetType.TShirt,
}

for i in AvatarAssetTypeMappings.assetTypeToAccessoryType do
    table.insert(u21, i)
end

for j in AvatarAssetTypeMappings.assetTypeToMakeupType do
    table.insert(u21, j)
end

local function getSignature(a1, a2, a3)
    -- Line: 38
    -- upvalues: getEquippedAssetIdsOfTypes (val), u21 (val)
    -- types: a2: string
    local v1
    local humanoidDescription = a1.humanoidDescription
    local v2 = {}

    if a2 == "full" then
        table.insert(v2, (tostring(a1.rigType)))
    end

    if a2 ~= "inPlace" then
        v1 = getEquippedAssetIdsOfTypes(a1, u21)
        table.sort(v1)
        table.insert(v2, (table.concat(v1, ",")))

        local v3 = {}

        for i, j in humanoidDescription:GetChildren() do
            if j:IsA("AvatarEffectDescription") and j.EffectType == Enum.AvatarEffectType.Spawn then
                table.insert(v3, (tostring(j.AssetId)))
            end
        end

        table.sort(v3)
        table.insert(v2, (table.concat(v3, ",")))
    end

    v1 = a3 ~= Enum.HumanoidRigType.R6
    table.insert(
        v2,
        (table.concat(
            {
                if not v1 then 0 else humanoidDescription.HeightScale,
                if not v1 then 0 else humanoidDescription.WidthScale,
                if not v1 then 0 else humanoidDescription.HeadScale,
                if not v1 then 0 else humanoidDescription.BodyTypeScale,
                if not v1 then 0 else humanoidDescription.ProportionScale,
                humanoidDescription.RunAnimation,
                humanoidDescription.WalkAnimation,
                humanoidDescription.FallAnimation,
                humanoidDescription.JumpAnimation,
                humanoidDescription.IdleAnimation,
                humanoidDescription.SwimAnimation,
                humanoidDescription.ClimbAnimation,
                humanoidDescription.MoodAnimation,
            },
            ","
        ))
    )

    return table.concat(v2, "|")
end

return function(a1, a2, a3) -- Line: 87; upvalues: getSignature (val); types: a2: table, a3: string?
    local v1 = {
        humanoidDescription = a1.humanoidDescription:Clone(),
        rigType = a1.rigType,
        gearId = a1.gearId,
    }

    for i, j in a2 do
        v1 = j(v1)
    end

    local v2 = a3 or "full"

    return (getSignature(v1, v2, v1.rigType)) ~= getSignature(a1, v2, v1.rigType)
end