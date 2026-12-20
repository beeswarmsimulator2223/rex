-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.CatalogViewRecycler.CatalogViewRecyclerRowViews
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)

require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)

local RowKind = require(script.Parent.CatalogViewRecyclerRows).RowKind

local function RowContent(a1) -- Line: 13; types: a1: table
    return a1.payload.renderInfo.render({index = a1.payload.index})
end

local function CatalogViewRecyclerChromeRow(a1) -- Line: 26
    return a1.payload
end

local v1 = {}

v1[RowKind.Row] = function(a1) -- Line: 17; upvalues: React (val), RowContent (val)
    return React.createElement(
        RowContent,
        {
            key = a1.itemKey .. "|" .. a1.payload.renderInfo.key,
            payload = a1.payload,
        }
    )
end

v1[RowKind.ListHeader] = CatalogViewRecyclerChromeRow
v1[RowKind.ListFooter] = CatalogViewRecyclerChromeRow

return {rowViews = v1}