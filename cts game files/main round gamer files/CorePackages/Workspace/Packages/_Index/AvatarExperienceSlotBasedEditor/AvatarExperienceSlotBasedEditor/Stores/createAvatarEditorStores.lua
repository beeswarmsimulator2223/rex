-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createAvatarEditorStores
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local FFlagAXEnableInventorySearch = require(Parent.AvatarExperienceFlags).FFlagAXEnableInventorySearch

require(script.Parent.Parent.Stores.createCategoryInventoryStore)

local createInventorySearchStore = require(script.Parent.Parent.Stores.createInventorySearchStore)
local createSortAndFiltersStore = require(script.Parent.Parent.Stores.createSortAndFiltersStore)

require(script.Parent.Parent.Stores.createThumbnailLatencyStore)

return function()
    -- Line: 39
    -- upvalues: createSortAndFiltersStore (val), FFlagAXEnableInventorySearch (val), createInventorySearchStore (val)
    local u0 = nil
    u0 = {
        categoryInventoryStores = {},
        sortAndFiltersStore = createSortAndFiltersStore(),
        thumbnailLatencyStores = {},
        inventorySearchStore = if not FFlagAXEnableInventorySearch then
            nil
        else
            createInventorySearchStore(function() -- Line: 43; upvalues: u0 (ref)
                local searchInventoryStores = u0.searchInventoryStores

                if not searchInventoryStores then
                    return
                end

                for i, j in searchInventoryStores do
                    j.startNewSearch()
                end
            end),
        searchInventoryStores = if not FFlagAXEnableInventorySearch then nil else {},
    }

    return u0
end