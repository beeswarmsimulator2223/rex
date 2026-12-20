-- Script path: game:GetService("CorePackages").Packages._Index.FocusNavigationUtils.FocusNavigationUtils.getAncestors
-- Decompile time: 0.56 ms

return function(a1) -- Line: 1; types: a1: userdata
    local v1 = {a1}
    local Parent_2 = a1

    while Parent_2.Parent do
        table.insert(v1, Parent_2.Parent)

        Parent_2 = Parent_2.Parent
    end

    return v1
end