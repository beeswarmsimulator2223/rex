-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.hydrateCatalogSortEntities
-- Decompile time: 4.56 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent

require(Parent.AvatarExperienceRodux)

local DataHydration = require(Parent.DataHydration)
local Promise = require(Parent.Promise)
local Logging = require(Parent.AppCommonLib).Logging

require(Parent.Http)
require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local collectDedupedHydrationContent = require(AvatarExperienceCatalog.Sdui.Utils.collectDedupedHydrationContent)
local buildHydrationReduxPayload = require(AvatarExperienceCatalog.Sdui.Utils.buildHydrationReduxPayload)

local function getSortedEntries(a1) -- Line: 36; upvalues: DataHydration (val); types: a1: number?
    local getLastReceivedSorts = DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getLastReceivedSorts

    if not getLastReceivedSorts then
        return nil
    end

    local v1 = getLastReceivedSorts(false)

    if v1 and next(v1) then
        local v2 = {}
        local v3 = v1

        for i, j in v3 do
            table.insert(
                v2,
                {id = i, data = j}
            )
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 54; types: a1: table, a2: table
                return (a1.data.hydrationPriority or 0) < (a2.data.hydrationPriority or 0)
            end
        )

        if a1 then
            v3 = {}

            for k = 1, (math.min(#v2, a1)) do
                table.insert(v3, v2[k])
            end

            v2 = v3
        end

        return v2
    end

    return nil
end

local function collectContent(a1) -- Line: 76; upvalues: collectDedupedHydrationContent (val); types: a1: table
    local content
    local v1 = {}

    for i, j in a1 do
        content = j.data.content

        if content then
            collectDedupedHydrationContent(
                content,
                v1,
                {},
                j.data.hydrationCount
            )
        end
    end

    return v1
end

local function groupContentByType(a1) -- Line: 95; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = tostring(j.type)

        if not v2[v1] then
            v2[v1] = {}
        end

        table.insert(v2[v1], j)
    end

    return v2
end

return function(a1, a2, a3, a4, a5)
    -- Line: 107
    -- upvalues: getSortedEntries (val), Promise (val), collectContent (val), groupContentByType (val)
    -- upvalues: buildHydrationReduxPayload (val), Logging (val)
    -- types: a1: function, a3: function, a4: table, a5: number?
    local v1 = getSortedEntries(a5)

    if not v1 then
        return Promise.resolve()
    end

    local v2 = collectContent(v1)

    if #v2 == 0 then
        return Promise.resolve()
    end

    local v3 = {}

    for i, j in groupContentByType(v2) do
        table.insert(
            v3,
            (((a4.HydrateWidgetContent(a2, j)):andThen(function(a1_2)
                -- Line: 134
                -- upvalues: buildHydrationReduxPayload (upval), j (val), a1 (val), a3 (val)
                local hydratedContent
                local responseBody = if not a1_2 then nil else a1_2.responseBody

                if (if not responseBody then nil else responseBody.hydratedContent) == nil then
                    return
                end

                a1(a3((buildHydrationReduxPayload(hydratedContent, j))))
            end)):catch(function(a1) -- Line: 144; upvalues: Logging (upval)
                Logging.warn("hydrateCatalogSortEntities: HydrateWidgetContent failed: " .. tostring(a1))
            end))
        )
    end

    return Promise.allSettled(v3)
end