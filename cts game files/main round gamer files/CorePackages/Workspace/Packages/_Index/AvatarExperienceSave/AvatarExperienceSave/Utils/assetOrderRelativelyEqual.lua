-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.assetOrderRelativelyEqual
-- Decompile time: 2.74 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
require(AvatarExperienceSave.Context.AvatarSaveContext)

return function(a1, a2, a3) -- Line: 17; types: a3: table
    local v1 = {}
    local EquippedAssets = a1.equipped.EquippedAssets
    local EquippedAssets_2 = a2.equipped.EquippedAssets

    if EquippedAssets == nil and EquippedAssets_2 == nil then
        return true
    end

    if EquippedAssets ~= nil and EquippedAssets_2 ~= nil then
        local v2
        local v3 = nil
        local v4 = nil
        local v5, v6, v7 = a1, a2, a3

        for i, j in EquippedAssets, v3, v4 do
            if v7[i] ~= nil then
                for k, n in j do
                    if n.order ~= nil then
                        table.insert(
                            v1,
                            {itemId = k, assetTypeId = i, order = n.order}
                        )
                    end
                end
            end
        end

        for m, i5 in v5.tryOn.OutfitTryOn.TryOnItems or {} do
            if v7[i5.itemSubType] ~= nil and i5.order ~= nil then
                table.insert(
                    v1,
                    {
                        itemId = i5.itemId,
                        assetTypeId = i5.itemSubType,
                        order = i5.order,
                    }
                )
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 61
                return a1.order < a2.order
            end
        )

        local order = nil
        v4 = nil
        local v8 = nil

        for i6, i7 in v1, v4, v8 do
            if order == nil then
                order = i7.order
            end

            if EquippedAssets_2[i7.assetTypeId] ~= nil
                and EquippedAssets_2[i7.assetTypeId][i7.itemId] ~= nil then
                if EquippedAssets_2[i7.assetTypeId][i7.itemId].order ~= nil
                    and not (EquippedAssets_2[i7.assetTypeId][i7.itemId].order < order) then
                    order = EquippedAssets_2[i7.assetTypeId][i7.itemId].order
                    continue
                end

                return false
            end

            v2 = false

            for i8, i9 in v6.tryOn.OutfitTryOn.TryOnItems or {} do
                if i7.itemId == i9.itemId then
                    if i9.order ~= nil and not (i9.order < order) then
                        v2 = true
                        order = i9.order
                        break
                    end

                    return false
                end
            end

            if not v2 then
                return false
            end
        end

        return true
    end

    return false
end