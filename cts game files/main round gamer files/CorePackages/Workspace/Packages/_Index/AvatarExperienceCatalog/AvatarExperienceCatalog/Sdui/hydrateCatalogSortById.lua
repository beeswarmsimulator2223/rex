-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.hydrateCatalogSortById
-- Decompile time: 3.27 ms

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

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 31
    -- upvalues: DataHydration (val), Promise (val), collectDedupedHydrationContent (val)
    -- upvalues: buildHydrationReduxPayload (val), Logging (val)
    -- types: a1: function, a3: function, a4: table, a5: string, a6: table?
    local v1 = DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getMarketplaceCatalogSort(a5)
    local v2 = if not v1 then nil else if not v1.data then nil else v1.data(false)

    if v2 and v2.content then
        local u62
        local v3 = {}

        collectDedupedHydrationContent(
            v2.content,
            v3,
            {},
            nil
        )

        if not a6 then
            u62 = v3
        else
            local v4
            u62 = {}
            local v5 = nil
            local v6 = nil

            for i, j in v3, v5, v6 do
                v4 = a6[tostring(j.type)]

                if not v4 or not v4[tostring(j.id)] then
                    table.insert(u62, j)
                end
            end
        end

        if #u62 == 0 then
            return (Promise.resolve())
        end

        return (((a4.HydrateWidgetContent(a2, u62)):andThen(function(a1_2)
            -- Line: 76
            -- upvalues: buildHydrationReduxPayload (upval), u62 (ref), a1 (val), a3 (val)
            local hydratedContent
            local responseBody = if not a1_2 then nil else a1_2.responseBody

            if (if not responseBody then nil else responseBody.hydratedContent) == nil then
                return
            end

            a1(a3((buildHydrationReduxPayload(hydratedContent, u62))))
        end)):catch(function(a1) -- Line: 86; upvalues: Logging (upval), a5 (val)
            Logging.warn("hydrateCatalogSortById: HydrateWidgetContent failed for sort " .. a5 .. ": " .. tostring(a1))
        end))
    end

    return Promise.resolve()
end