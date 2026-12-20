-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.CollectionBreakpointConfig
-- Decompile time: 3.65 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent

require(CollectionViews.CollectionViewTypes)

local u72 = if not (require(Parent.SharedFlags)).FFlagLuaAppCompositionLegacyLayout then
    {
        {
            maxWidth = 499,
            items = {
                XSmall = 3,
                Small = 3,
                Medium = 2,
                Large = 1,
                XLarge = 1,
            },
        },
        {
            maxWidth = 600,
            items = {
                XSmall = 4,
                Small = 4,
                Medium = 2,
                Large = 1,
                XLarge = 1,
            },
        },
        {
            maxWidth = 799,
            items = {
                XSmall = 6,
                Small = 4,
                Medium = 2,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1140,
            items = {
                XSmall = 9,
                Small = 6,
                Medium = 3,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1520,
            items = {
                XSmall = 12,
                Small = 8,
                Medium = 4,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1919,
            items = {
                XSmall = 16,
                Small = 8,
                Medium = 4,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = (1 / 0),
            items = {
                XSmall = 16,
                Small = 10,
                Medium = 5,
                Large = 4,
                XLarge = 1,
            },
        },
    }
else
    {
        {
            maxWidth = 475,
            items = {
                XSmall = 3,
                Small = 3,
                Medium = 2,
                Large = 1,
                XLarge = 1,
            },
        },
        {
            maxWidth = 587,
            items = {
                XSmall = 4,
                Small = 3,
                Medium = 2,
                Large = 1,
                XLarge = 1,
            },
        },
        {
            maxWidth = 679,
            items = {
                XSmall = 5,
                Small = 3,
                Medium = 2,
                Large = 1,
                XLarge = 1,
            },
        },
        {
            maxWidth = 711,
            items = {
                XSmall = 5,
                Small = 3,
                Medium = 2,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 743,
            items = {
                XSmall = 5,
                Small = 4,
                Medium = 2,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 859,
            items = {
                XSmall = 6,
                Small = 4,
                Medium = 2,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 893,
            items = {
                XSmall = 7,
                Small = 4,
                Medium = 2,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 975,
            items = {
                XSmall = 7,
                Small = 6,
                Medium = 3,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 995,
            items = {
                XSmall = 8,
                Small = 6,
                Medium = 3,
                Large = 2,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1091,
            items = {
                XSmall = 8,
                Small = 6,
                Medium = 3,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1175,
            items = {
                XSmall = 9,
                Small = 6,
                Medium = 3,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1207,
            items = {
                XSmall = 9,
                Small = 8,
                Medium = 4,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1323,
            items = {
                XSmall = 10,
                Small = 8,
                Medium = 4,
                Large = 3,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1439,
            items = {
                XSmall = 11,
                Small = 8,
                Medium = 4,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1457,
            items = {
                XSmall = 12,
                Small = 8,
                Medium = 4,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1667,
            items = {
                XSmall = 12,
                Small = 10,
                Medium = 5,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1787,
            items = {
                XSmall = 13,
                Small = 10,
                Medium = 5,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1847,
            items = {
                XSmall = 14,
                Small = 10,
                Medium = 5,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 1907,
            items = {
                XSmall = 14,
                Small = 12,
                Medium = 6,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = 2027,
            items = {
                XSmall = 15,
                Small = 12,
                Medium = 6,
                Large = 4,
                XLarge = 1,
            },
        },
        {
            maxWidth = (1 / 0),
            items = {
                XSmall = 16,
                Small = 12,
                Medium = 6,
                Large = 4,
                XLarge = 1,
            },
        },
    }

return {
    resolveBreakpoint = function(a1) -- Line: 53; upvalues: u72 (val); types: a1: number
        for i, j in u72 do
            if a1 <= j.maxWidth then
                return i
            end
        end

        return #u72
    end,
    getItemsPerRow = function(a1, a2) -- Line: 62; upvalues: u72 (val); types: a1: number
        local v1 = u72[a1]

        if v1 then
            return v1.items[a2] or 1
        end

        return 1
    end,
}