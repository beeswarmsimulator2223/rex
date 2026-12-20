-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Stores.itemGiftabilityCacheKey
-- Decompile time: 0.96 ms

local Gifting = script:FindFirstAncestor("Gifting")
local ItemType = require(Gifting.Enums.ItemType)

require(Gifting.Types)

return {
    buildItemGiftabilityKey = function(a1) -- Line: 13
        return (("%*:%*"):format(a1.itemType, a1.itemId))
    end,
    parseItemGiftabilityKey = function(a1) -- Line: 21; upvalues: ItemType (val); types: a1: string
        local v1 = string.find(a1, ":", 1, true)

        if v1 == nil then
            return nil
        end

        local v2 = ItemType.fromValue((string.sub(a1, 1, v1 - 1)))

        if v2 ~= nil and v2 ~= ItemType.Invalid then
            local v3 = string.sub(a1, v1 + 1)

            if v3 == "" then
                return nil
            end

            return {itemType = v2, itemId = v3}
        end

        return nil
    end,
}