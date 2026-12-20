-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Composer.truncateToMaxLength
-- Decompile time: 1.44 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: number
    local v1 = math.max(0, (math.floor(a2)))
    local v2 = utf8.len(a1)

    if v2 == nil then
        if v1 < #a1 then
            return (string.sub(a1, 1, v1))
        end

        return a1
    end

    if v2 <= v1 then
        return a1
    end

    return (string.sub(a1, 1, (utf8.offset(a1, v1 + 1)) - 1))
end