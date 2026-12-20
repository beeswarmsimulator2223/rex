-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.resolveSduiFocusedSortContext
-- Decompile time: 1.41 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local Logging = require(Parent.AppCommonLib).Logging

return function(a1) -- Line: 28; upvalues: Logging (val); types: a1: table
    local selectedCategoryId = a1.selectedCategoryId

    if not selectedCategoryId then
        Logging.warn("resolveSduiFocusedSortContext: nil selectedCategoryId at click time " .. "(sortId=" .. (tostring(a1.sortId)) .. ", route=" .. (tostring(a1.routeName)) .. "); SDUI See All handoff aborted before context lookup.")
        return nil
    end

    local v1 = a1.getContextForWidgetsById(a1.routeName, selectedCategoryId, a1.selectedSubcategoryId)

    if v1 then
        return v1
    end

    Logging.warn("resolveSduiFocusedSortContext: getContextForWidgetsById returned nil " .. "(sortId=" .. (tostring(a1.sortId)) .. ", route=" .. (tostring(a1.routeName)) .. ", categoryId=" .. (tostring(selectedCategoryId)) .. ", subcategoryId=" .. (tostring(a1.selectedSubcategoryId)) .. "); SDUI See All handoff aborted because the reader-aligned ContextWidgetInfo key could not be built.")

    return nil
end