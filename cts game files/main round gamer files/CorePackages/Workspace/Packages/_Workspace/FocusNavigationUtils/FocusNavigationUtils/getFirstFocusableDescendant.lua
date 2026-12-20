-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.getFirstFocusableDescendant
-- Decompile time: 0.62 ms

return function(a1) -- Line: 1; types: a1: userdata
    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Selectable and j.Visible then
            return j
        end
    end

    return nil
end