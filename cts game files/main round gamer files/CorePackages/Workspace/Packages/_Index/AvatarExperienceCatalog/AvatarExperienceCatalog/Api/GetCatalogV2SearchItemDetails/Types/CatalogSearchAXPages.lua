-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogV2SearchItemDetails.Types.CatalogSearchAXPages
-- Decompile time: 1.99 ms

require(script.Parent.AXPagesTypes)

local AXPagesImpl = require(script.Parent.AXPagesImpl)
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent

require(Parent.LuauPolyfill)

local getCatalogV2SearchItemDetails = (require(script.Parent.Parent.getCatalogV2SearchItemDetails)).getCatalogV2SearchItemDetails
require(AvatarExperienceCatalog.Models.CatalogV2SearchItemDetails)

local function fetchNextPage(a1, a2, a3)
    -- Line: 21
    -- upvalues: getCatalogV2SearchItemDetails (val)
    -- types: a1: function, a3: string
    if a3 and a3 ~= "" then
        a2.cursor = a3
    end

    local v1 = (getCatalogV2SearchItemDetails(a1, a2)):expect()
    local v2 = {data = v1 and v1.data or {}}
    v2.nextPageCursor = v1 and v1.nextPageCursor or nil

    return v2
end

return {
    new = function(a1, a2, a3, a4)
        -- Line: 42
        -- upvalues: fetchNextPage (val), AXPagesImpl (val)
        -- types: a1: function, a3: table, a4: string?
        return AXPagesImpl.new(
            a3,
            a4,
            function(a1_2) -- Line: 49; upvalues: fetchNextPage (upval), a1 (val), a2 (val); types: a1_2: string
                return (fetchNextPage(a1, a2, a1_2))
            end
        )
    end,
}