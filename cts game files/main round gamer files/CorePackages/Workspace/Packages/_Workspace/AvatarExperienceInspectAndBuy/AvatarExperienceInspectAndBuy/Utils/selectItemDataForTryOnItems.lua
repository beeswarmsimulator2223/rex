-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.selectItemDataForTryOnItems
-- Decompile time: 2.73 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)
require(Parent.AvatarExperienceRodux)

local buildItemDataFromAXRodux = require(AvatarExperienceInspectAndBuy.Utils.buildItemDataFromAXRodux)

return function(a1, a2) -- Line: 15; upvalues: buildItemDataFromAXRodux (val)
    local v1 = {}

    if a1 and a2 then
        local v2
        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            v2 = buildItemDataFromAXRodux(a1, j.itemId, j.itemType)

            if v2 then
                table.insert(
                    v1,
                    {
                        itemData = v2,
                        isEquipped = j.selectedInTryOnManager == true,
                        ordering = j.itemRecency or 0,
                    }
                )
            end
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 34
                if a1.ordering ~= a2.ordering then
                    return a1.ordering < a2.ordering
                end

                if a1.itemData.id ~= a2.itemData.id then
                    return (tostring(a1.itemData.id)) < tostring(a2.itemData.id)
                end

                return (tostring(a1.itemData.itemType)) < tostring(a2.itemData.itemType)
            end
        )

        return v1
    end

    return v1
end