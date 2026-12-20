-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.buildOrderedWidgetsFromCatalogPage
-- Decompile time: 4.27 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local DataHydration = require(Parent.DataHydration)
local getSduiApiStore = (require(Parent.SduiSharedUtilities)).getSduiApiStore

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local function asLegacyContent(a1) -- Line: 28
    if typeof(a1) ~= "table" then
        return {}
    end

    local v1 = {}

    for i, j in a1 do
        if typeof(j) == "table" then
            table.insert(v1, j)
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: getSduiApiStore (val), DataHydration (val), asLegacyContent (val)
    -- types: a1: string, a2: string?
    local v1 = {}
    local v2 = getSduiApiStore().getInputData(a1, a2)

    if typeof(v2) ~= "table" then
        return v1
    end

    local entry_order = v2.entry_order
    local entry_map = v2.entry_map

    if typeof(entry_order) == "table" and typeof(entry_map) == "table" then
        local id_2, v3, v4, v5, value_2
        local v6 = DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false)
        local v7 = nil
        local v8 = nil

        for i, j in entry_order, v7, v8 do
            if typeof(j) == "string" and j ~= "" then
                v3 = entry_map[j]

                if typeof(v3) == "table" then
                    value_2 = nil

                    if typeof(v3.input_data) == "table"
                        and typeof(v3.input_data.kind) == "table"
                        and typeof(v3.input_data.kind.value) == "table" then
                        value_2 = v3.input_data.kind.value
                    end

                    id_2 = if typeof(value_2) ~= "table" then
                        nil
                    else
                        if typeof(value_2.id) ~= "string" then nil else value_2.id

                    if id_2 ~= nil and id_2 ~= "" then
                        v4 = v6.getMarketplaceCatalogSort(id_2)
                        v5 = if not v4 then nil else if not v4.data then nil else v4.data(false)

                        if not v5 then
                            table.insert(
                                v1,
                                {id = id_2, content = {}}
                            )
                        else
                            table.insert(
                                v1,
                                {
                                    id = id_2,
                                    type = v5.type,
                                    tagId = v5.tagId,
                                    content = asLegacyContent(v5.content),
                                }
                            )
                        end
                    end
                end
            end
        end

        return v1
    end

    return v1
end