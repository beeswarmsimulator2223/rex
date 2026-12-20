-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.shopItemSelection
-- Decompile time: 4.88 ms

local v1
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")

require(InExperienceShop.Types)

local function findItemById(a1, a2, a3) -- Line: 10; types: a1: table, a2: string?
    if a2 ~= nil and a3 ~= nil then
        local v1 = nil
        local v2 = nil

        for i, j in a1, v1, v2 do
            for k, n in j.items do
                if n.id == v3 and n.itemType == v4 then
                    return n
                end
            end
        end

        return nil
    end

    return nil
end

local function findBonusItemById(a1, a2, a3) -- Line: 24; types: a1: table, a2: string?
    if a2 ~= nil and a3 ~= nil then
        local bonusItemDetails, bonusItemDetails_2, featuredRobuxPackage, robuxPackages
        local v1 = nil
        local v2 = nil
        local v3, v4 = a2, a3

        for i, j in a1, v1, v2 do
            featuredRobuxPackage = j.featuredRobuxPackage

            if featuredRobuxPackage ~= nil then
                bonusItemDetails_2 = featuredRobuxPackage.bonusItemDetails

                if bonusItemDetails_2 ~= nil
                    and bonusItemDetails_2.id == v3
                    and bonusItemDetails_2.itemType == v4 then
                    return bonusItemDetails_2
                end
            end

            robuxPackages = j.robuxPackages

            if robuxPackages ~= nil then
                for k, n in robuxPackages do
                    bonusItemDetails = n.bonusItemDetails

                    if bonusItemDetails ~= nil
                        and bonusItemDetails.id == v3
                        and bonusItemDetails.itemType == v4 then
                        return bonusItemDetails
                    end
                end
            end
        end

        return nil
    end

    return nil
end

return {
    findItemById = findItemById,
    findBonusItemById = findBonusItemById,
    resolveItemForSelection = function(a1, a2, a3)
        -- Line: 53
        -- upvalues: findItemById (val), findBonusItemById (val)
        -- types: a1: table, a2: string?
        local v1 = findItemById(a1, a2, a3)

        if v1 ~= nil then
            return v1
        end

        return (findBonusItemById(a1, a2, a3))
    end,
    isRobuxBonusOnlySelection = function(a1, a2, a3)
        -- Line: 67
        -- upvalues: findItemById (val), findBonusItemById (val)
        -- types: a1: table, a2: string?
        if a2 ~= nil and a3 ~= nil then
            if findItemById(a1, a2, a3) ~= nil then
                return false
            end

            return findBonusItemById(a1, a2, a3) ~= nil
        end

        return false
    end,
}