-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.getTopmostFocusableDescendant
-- Decompile time: 1.36 ms

return function(a1) -- Line: 2; types: a1: userdata
    local v1
    local v2 = nil

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Selectable and j.Visible then
            v1 = true

            if v2 ~= nil then
                v1 = true

                if not (j.AbsolutePosition.Y < v2.AbsolutePosition.Y) then
                    v1 = false

                    if j.AbsolutePosition.Y == v2.AbsolutePosition.Y then
                        v1 = j.AbsolutePosition.X < v2.AbsolutePosition.X
                    end
                end
            end

            if v1 then
                v2 = j
            end
        end
    end

    return v2
end