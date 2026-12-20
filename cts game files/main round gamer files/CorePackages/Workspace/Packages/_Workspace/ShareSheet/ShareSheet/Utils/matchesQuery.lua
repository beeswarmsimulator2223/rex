-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Utils.matchesQuery
-- Decompile time: 0.77 ms

return function(a1, ...) -- Line: 1; types: a1: string
    for i, j in {...} do
        if string.find(string.lower(j), a1, 1, true) ~= nil then
            return true
        end
    end

    return false
end