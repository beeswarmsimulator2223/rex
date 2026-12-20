-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Analytics.getTileRowInSort
-- Decompile time: 0.46 ms

return function(a1, a2, a3) -- Line: 1; types: a1: number?, a2: number?, a3: number?
    if a1 and a2 and a3 and a3 ~= 0 then
        return a2 + math.ceil(a1 / a3) - 1
    end

    return nil
end