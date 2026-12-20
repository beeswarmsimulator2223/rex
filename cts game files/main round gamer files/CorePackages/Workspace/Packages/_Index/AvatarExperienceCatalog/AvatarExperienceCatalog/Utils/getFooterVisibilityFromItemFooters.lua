-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.getFooterVisibilityFromItemFooters
-- Decompile time: 0.70 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
require(AvatarExperienceCatalog.Models.WidgetListInfo)

return function(a1) -- Line: 11; types: a1: table?
    local v1 = {isCreatorNameVisible = false, isTitleVisible = false, isPriceVisible = false}

    if not a1 then
        return v1
    end

    for i, j in a1 do
        if j.contentType == "AgentName" then
            v1.isCreatorNameVisible = true
        elseif j.contentType == "Price" then
            v1.isPriceVisible = true
        elseif j.contentType == "ItemName" then
            v1.isTitleVisible = true
        end
    end

    return v1
end