-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.CatalogViewRecycler.CatalogViewRecyclerRows
-- Decompile time: 2.84 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.React)
require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
require(script.Parent.CatalogViewRecyclerTypes)

local u20 = table.freeze({Row = "row", ListHeader = "listHeader", ListFooter = "listFooter"})

return {
    LIST_HEADER_KEY = "listHeader",
    LIST_FOOTER_KEY = "listFooter",
    RowKind = u20,
    getOrganicRowKey = function(a1, a2) -- Line: 39; types: a1: table, a2: number
        local v1 = a1[1]

        if v1 and v1.id ~= nil then
            return "organicContentRow_" .. (tostring(v1.type)) .. ":" .. v1.id
        end

        return "organicContentRow_" .. a2
    end,
    buildCatalogFeedItems = function(a1, a2, a3, a4) -- Line: 48; upvalues: u20 (val); types: a1: table, a4: table?
        local recyclerKey, v1, v2, v3, v4, v5, v6
        local v7 = {}
        local u144 = {}
        local v8 = {}

        local function getUniqueKey(a1) -- Line: 59; upvalues: u144 (val); types: a1: string
            local v1 = a1
            local v2 = 1

            while u144[v1] do
                v2 = v2 + 1
                v1 = a1 .. "#" .. v2
            end

            u144[v1] = true

            return v1
        end

        if a2 ~= nil then
            v1 = {}
            v2 = "listHeader"
            v3 = 1

            while u144[v2] do
                v3 = v3 + 1
                v2 = "listHeader" .. "#" .. v3
            end

            u144[v2] = true
            v1.key = v2
            v1.kind = u20.ListHeader
            v1.payload = a2

            table.insert(v7, v1)
        end

        local v9 = nil
        v1 = nil

        for i, j in a1, v9, v1 do
            recyclerKey = j.recyclerKey or j.key
            v4 = recyclerKey
            v6 = 1

            while u144[v4] do
                v6 = v6 + 1
                v4 = recyclerKey .. "#" .. v6
            end

            u144[v4] = true
            v5 = if not a4 then nil else a4.rowPayloadsByKey[v4]
            v8[v4] = if not v5 or v5.renderInfo ~= j or v5.index ~= i then
                table.freeze({renderInfo = j, index = i})
            else
                v5

            table.insert(
                v7,
                {key = v4, kind = u20.Row, payload = v6}
            )
        end

        if a3 ~= nil then
            v1 = {}
            v2 = "listFooter"
            v3 = 1

            while u144[v2] do
                v3 = v3 + 1
                v2 = "listFooter" .. "#" .. v3
            end

            u144[v2] = true
            v1.key = v2
            v1.kind = u20.ListFooter
            v1.payload = a3

            table.insert(v7, v1)
        end

        return {items = v7, rowPayloadsByKey = v8}
    end,
}