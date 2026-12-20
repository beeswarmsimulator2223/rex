-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.TryOns.getEquippableAssetsFromTryOnItems
-- Decompile time: 1.84 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local Constants = require(Parent.AvatarExperienceCommon).Constants

return function(a1) -- Line: 14; upvalues: Constants (val); types: a1: table
    local v1, v2
    table.sort(
        a1,
        function(a1, a2) -- Line: 25
            return (tonumber(a1.itemRecency)) < tonumber(a2.itemRecency)
        end
    )

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if j.itemId ~= Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
            if j.itemType == Enum.AvatarItemType.Asset.Name then
                table.insert(
                    v3,
                    {
                        assetId = j.itemId,
                        assetTypeId = j.itemSubType,
                        order = j.order,
                    }
                )
            elseif j.itemType == Enum.AvatarItemType.Bundle.Name then
                v1 = nil
                v2 = nil

                for k, n in j.bundleInfo, v1, v2 do
                    table.insert(
                        v3,
                        {
                            assetId = k,
                            assetTypeId = n.assetType,
                            headShape = if not n then nil else n.headShape,
                        }
                    )
                end
            end
        end
    end

    return v3
end