-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.FindFirstAncestorWithTag
-- Decompile time: 0.57 ms

function FindFirstAncestorWithTag(a1, a2) -- Line: 1; types: a1: userdata?, a2: string
    if a1 == nil then
        return nil
    end

    if a1:HasTag(a2) then
        return a1
    end

    return FindFirstAncestorWithTag(a1.Parent, a2)
end

return FindFirstAncestorWithTag