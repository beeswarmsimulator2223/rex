-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.insertNewlineAtCursor
-- Decompile time: 1.14 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: number
    local v1, v2

    if a2 < 1 then
        v1 = utf8.len(a1)
        v2 = a1 .. "\n"

        if v1 then
            return v2, v1 + 1
        end

        return v2, 1
    end

    v1 = utf8.offset(a1, a2)

    if v1 ~= nil then
        return (string.sub(a1, 1, v1 - 1)) .. "\n" .. (string.sub(a1, v1)), a2 + 1
    end

    v2 = utf8.len(a1)
    local v3 = a1 .. "\n"

    if v2 then
        return v3, v2 + 1
    end

    return v3, 1
end