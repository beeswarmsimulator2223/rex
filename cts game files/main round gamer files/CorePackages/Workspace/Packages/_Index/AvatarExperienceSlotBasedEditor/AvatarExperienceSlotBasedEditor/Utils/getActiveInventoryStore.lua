-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.getActiveInventoryStore
-- Decompile time: 0.37 ms

require(script.Parent.Parent.Stores.createAvatarEditorStores)
require(script.Parent.Parent.Stores.createCategoryInventoryStore)

return function(a1, a2, a3) -- Line: 11; types: a2: string, a3: boolean
    local searchInventoryStores = a1.searchInventoryStores

    if a3 and searchInventoryStores and searchInventoryStores[a2] then
        return searchInventoryStores[a2]
    end

    return a1.categoryInventoryStores[a2]
end