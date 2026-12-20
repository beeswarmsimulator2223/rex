-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.isFocusInContainer
-- Decompile time: 1.09 ms

local GuiService = game:GetService("GuiService")
return function(a1) -- Line: 3; upvalues: GuiService (val); types: a1: userdata?
    local SelectedCoreObject = GuiService.SelectedCoreObject

    if not a1 or not SelectedCoreObject then
        return false
    end

    local v1 = true

    if SelectedCoreObject ~= a1 then
        v1 = SelectedCoreObject:IsDescendantOf(a1)
    end

    return v1 and SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
end