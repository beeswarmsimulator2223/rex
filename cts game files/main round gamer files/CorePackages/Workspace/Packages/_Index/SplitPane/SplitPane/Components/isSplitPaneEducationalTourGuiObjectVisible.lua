-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.isSplitPaneEducationalTourGuiObjectVisible
-- Decompile time: 0.40 ms

return function(a1) -- Line: 2; types: a1: userdata
    if a1.Parent == nil then
        return false
    end

    local Parent = a1

    while Parent ~= nil do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return true
end