-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.limitUtf16Length
-- Decompile time: 0.88 ms

return function(a1, a2) -- Line: 2; types: a1: string, a2: number
    if #a1 <= a2 then
        return a1
    end

    local v1 = 0
    local v2 = a1

    for i, j in utf8.codes(a1) do
        v1 = v1 + (if not (j > 65535) then 1 else 2)

        if v3 < v1 then
            return (string.sub(v2, 1, i - 1))
        end
    end

    return v2
end