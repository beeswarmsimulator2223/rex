-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.foldSearchText
-- Decompile time: 0.42 ms

return function(a1) -- Line: 4; types: a1: string
    if utf8.len(a1) == nil then
        return string.lower(a1)
    end

    return string.lower(utf8.nfdnormalize(a1))
end