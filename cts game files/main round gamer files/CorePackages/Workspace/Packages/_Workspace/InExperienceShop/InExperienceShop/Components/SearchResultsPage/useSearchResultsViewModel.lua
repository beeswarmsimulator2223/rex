-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchResultsPage.useSearchResultsViewModel
-- Decompile time: 5.30 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local FFlagShopUseFuzzySearch = require(InExperienceShop.Flags.FFlagShopUseFuzzySearch)
require(script.Parent.SearchResultsView)

local searchMatchers = require(script.Parent.searchMatchers)
local u29 = {}

local function compositeKey(a1) -- Line: 37
    return a1.id .. "|" .. tostring(a1.itemType)
end

local function collectUniqueItems(a1) -- Line: 41; types: a1: table
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        for k, n in j.items do
            v1 = n.id .. "|" .. tostring(n.itemType)

            if not v2[v1] then
                v2[v1] = true
                table.insert(v3, n)
            end
        end
    end

    return v3
end

local function computeState(a1, a2) -- Line: 58; types: a1: string, a2: number
    if a1 == "" then
        return "hint"
    end

    if a2 == 0 then
        return "empty"
    end

    return "results"
end

return function(a1)
    -- Line: 68
    -- upvalues: React (val), collectUniqueItems (val), FFlagShopUseFuzzySearch (val), searchMatchers (val)
    -- upvalues: Constants (val), u29 (val)
    -- types: a1: table
    local committedQuery = a1.committedQuery
    local sections = a1.sections
    local v1 = {sections, committedQuery}
    local u9 = React.useMemo(
        function()
            -- Line: 72
            -- upvalues: committedQuery (val), collectUniqueItems (upval), sections (val)
            -- upvalues: FFlagShopUseFuzzySearch (upval), searchMatchers (upval), Constants (upval)
            if committedQuery == "" then
                return {}
            end

            return (if not FFlagShopUseFuzzySearch then searchMatchers.substringMatch else searchMatchers.fuzzyMatch)(collectUniqueItems(sections), committedQuery, Constants.MAX_SEARCH_RESULTS)
        end,
        v1
    )
    local u14 = math.min(a1.itemsPerRow, Constants.ITEMS_PER_SECTION)
    local itemsPerRow_2 = a1.itemsPerRow
    local v2 = {u9, u14}
    local v3 = React.useMemo(
        function() -- Line: 86; upvalues: u9 (val), u29 (upval), u14 (val)
            local move, v1, v2

            if #u9 == 0 then
                return u29
            end

            local v3 = {}
            local v4 = #u9

            for i = 1, v4, u14 do
                v1 = {}
                move = table.move
                v2 = math.min(i + u14 - 1, #u9)

                move(u9, i, v2, 1, v1)
                table.insert(v3, v1)
            end

            return v3
        end,
        v2
    )
    local onItemActivated = a1.onItemActivated
    local v4 = #v3

    return {
        rows = v3,
        columnCount = itemsPerRow_2,
        onItemActivated = onItemActivated,
        LayoutOrder = a1.LayoutOrder,
        state = if committedQuery ~= "" then if v4 ~= 0 then "results" else "empty" else "hint",
    }
end