-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildSearchAvatarInventoryQuery
-- Decompile time: 5.10 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local InventorySearchConstants = require(AvatarExperienceSlotBasedEditor.InventorySearchConstants)

require(AvatarExperienceSlotBasedEditor.Types)

local InventorySearchSortOption = require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchSortOption)

local function isSortOption(a1) -- Line: 14; upvalues: InventorySearchSortOption (val); types: a1: string
    for i, j in InventorySearchSortOption do
        if j == a1 then
            return true
        end
    end

    return false
end

local function isPositiveInteger(a1) -- Line: 23
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 1 then
            v1 = a1 % 1 == 0
        end
    end

    return v1
end

return function(a1)
    -- Line: 49
    -- upvalues: InventorySearchSortOption (val), InventorySearchConstants (val), HttpService (val)
    local itemCategories, pageLimit, v1, v2, v3, v4, v5

    if type(a1.query) ~= "string" then
        return nil
    end

    local v6 = string.match(a1.query, "^%s*(.-)%s*$")

    if v6 == "" or not utf8.len(v6) then
        return nil
    end

    local sortOption = a1.sortOption or InventorySearchSortOption.Relevance
    local v7 = nil

    for i, j in InventorySearchSortOption, v7 do
        if j == sortOption then
            if false then
                return nil
            end

            v5 = {query = v6, sortOption = sortOption}
            itemCategories = a1.itemCategories

            if itemCategories ~= nil then
                if #itemCategories == 0 then
                    return nil
                end

                for k, n in itemCategories do
                    v1 = InventorySearchConstants.SearchableSubtypesByItemType[n.itemType]

                    if v1 and v1[n.itemSubType] then
                        v2 = k - 1
                        v3 = ("itemCategories[%*].itemType"):format(v2)
                        v5[v3] = n.itemType
                        v3 = ("itemCategories[%*].itemSubType"):format(v2)
                        v5[v3] = n.itemSubType
                        continue
                    end

                    return nil
                end
            end

            if a1.pageLimit == nil then
                if a1.pageToken ~= nil and a1.pageToken ~= "" then
                    v5.pageToken = a1.pageToken
                end

                v7 = {}

                for i6, i7 in v5 do
                    v4 = tostring(i7)
                    v7[i6] = (HttpService:UrlEncode(v4))
                end

                return v7
            end

            pageLimit = a1.pageLimit
            v7 = false

            if type(pageLimit) == "number" then
                v7 = false

                if pageLimit >= 1 then
                    v7 = pageLimit % 1 == 0
                end
            end

            if v7 and not (InventorySearchConstants.MaxPageLimit < a1.pageLimit) then
                v5.pageLimit = a1.pageLimit

                if a1.pageToken ~= nil and a1.pageToken ~= "" then
                    v5.pageToken = a1.pageToken
                end

                v7 = {}

                for m, i5 in v5 do
                    v4 = tostring(i5)
                    v7[m] = (HttpService:UrlEncode(v4))
                end

                return v7
            end

            return nil
        end
    end

    if true then
        return nil
    end

    v5 = {query = v6, sortOption = sortOption}
    itemCategories = a1.itemCategories

    if itemCategories ~= nil then
        if #itemCategories == 0 then
            return nil
        end

        for i8, i9 in itemCategories do
            v1 = InventorySearchConstants.SearchableSubtypesByItemType[i9.itemType]

            if v1 and v1[i9.itemSubType] then
                v2 = i8 - 1
                v3 = ("itemCategories[%*].itemType"):format(v2)
                v5[v3] = i9.itemType
                v3 = ("itemCategories[%*].itemSubType"):format(v2)
                v5[v3] = i9.itemSubType
                continue
            end

            return nil
        end
    end

    if a1.pageLimit == nil then
        if a1.pageToken ~= nil and a1.pageToken ~= "" then
            v5.pageToken = a1.pageToken
        end

        v7 = {}

        for i12, i13 in v5 do
            v4 = tostring(i13)
            v7[i12] = (HttpService:UrlEncode(v4))
        end

        return v7
    end

    pageLimit = a1.pageLimit
    v7 = false

    if type(pageLimit) == "number" then
        v7 = false

        if pageLimit >= 1 then
            v7 = pageLimit % 1 == 0
        end
    end

    if v7 and not (InventorySearchConstants.MaxPageLimit < a1.pageLimit) then
        v5.pageLimit = a1.pageLimit

        if a1.pageToken ~= nil and a1.pageToken ~= "" then
            v5.pageToken = a1.pageToken
        end

        v7 = {}

        for i10, i11 in v5 do
            v4 = tostring(i11)
            v7[i10] = (HttpService:UrlEncode(v4))
        end

        return v7
    end

    return nil
end