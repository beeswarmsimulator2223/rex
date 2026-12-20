-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.wearOutfitAssets
-- Decompile time: 9.31 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId
local EngineFeature = game:GetEngineFeature("EnableFacsDisableOverride2")

local function toVector3(a1) -- Line: 25; types: a1: table?
    if a1 then
        return (Vector3.new(a1.X, a1.Y, a1.Z))
    end

    return nil
end

local function applyHeadMeta(a1, a2)
    -- Line: 32
    -- upvalues: EngineFeature (val), HumanoidDescriptionAssets (val)
    -- types: a1: userdata
    if EngineFeature then
        a1.StaticFacialAnimation = (if not a2 then nil else a2.staticFacialAnimation) == true
    end

    local headShape = if not a2 then nil else a2.headShape
    local v1 = HumanoidDescriptionAssets.getHeadPartDescription(a1)

    if v1 then
        v1.HeadShape = if headShape == nil then "" else if headShape ~= "Default" then headShape else ""
    end
end

return function(a1, a2)
    -- Line: 44
    -- upvalues: HumanoidDescriptionAssets (val), assetTypeFromId (val), EngineFeature (val)
    -- types: a1: userdata
    local headShape, meta, order, position, rotation, scale, v1, v2, v3
    local v4 = HumanoidDescriptionAssets.getAccessories(a1)
    local id = nil
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in a2.assets, v5, v6 do
        v3 = assetTypeFromId[j.assetType.id]

        if v3 ~= nil then
            if v3 ~= Enum.AvatarAssetType.Gear then
                meta = j.meta
                order = if not meta then nil else meta.order
                v1 = HumanoidDescriptionAssets.createAccessoryInfo(j.id, v3, order)

                if v1 then
                    if meta then
                        position = meta.position
                        v1.Position = if not position then
                            nil
                        else
                            Vector3.new(position.X, position.Y, position.Z)
                        rotation = meta.rotation
                        v1.Rotation = if not rotation then
                            nil
                        else
                            Vector3.new(rotation.X, rotation.Y, rotation.Z)
                        scale = meta.scale
                        v1.Scale = if not scale then
                            nil
                        else
                            Vector3.new(scale.X, scale.Y, scale.Z)
                    end

                    table.insert(v4, v1)
                elseif not HumanoidDescriptionAssets.setPropertyAsset(v7, v3, j.id) then
                    HumanoidDescriptionAssets.addChildAsset(v7, v3, j.id, order)
                elseif v3 == Enum.AvatarAssetType.Head
                    or v3 == Enum.AvatarAssetType.DynamicHead then
                    if EngineFeature then
                        v7.StaticFacialAnimation = (if not meta then nil else meta.staticFacialAnimation)
                            == true
                    end

                    headShape = if not meta then nil else meta.headShape
                    v2 = HumanoidDescriptionAssets.getHeadPartDescription(v7)

                    if v2 then
                        v2.HeadShape = if headShape == nil then
                            ""
                        else
                            if headShape ~= "Default" then headShape else ""
                    end
                end
            else
                id = j.id
            end
        end
    end

    v7:SetAccessories(v4, true)

    return id
end