-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getUtf16Length
-- Decompile time: 0.58 ms

return function(a1) -- Line: 2; types: a1: string
    local v1 = 0

    for i, j in utf8.codes(a1) do
        v1 = v1 + (if not (j > 65535) then 1 else 2)
    end

    return v1
end