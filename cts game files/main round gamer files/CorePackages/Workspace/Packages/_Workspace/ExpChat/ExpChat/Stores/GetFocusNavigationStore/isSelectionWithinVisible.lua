-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetFocusNavigationStore.isSelectionWithinVisible
-- Decompile time: 0.80 ms

return function(a1, a2) -- Line: 8; types: a1: userdata?, a2: userdata?
    if a1 ~= nil and a2 ~= nil then
        if a1 ~= a2 and not a1:IsDescendantOf(a2) then
            return false
        end

        local Parent = a1

        while Parent ~= nil do
            if Parent:IsA("GuiObject") and not Parent.Visible then
                return false
            end

            if Parent == v1 then
                break
            end

            Parent = Parent.Parent
        end

        return true
    end

    return false
end