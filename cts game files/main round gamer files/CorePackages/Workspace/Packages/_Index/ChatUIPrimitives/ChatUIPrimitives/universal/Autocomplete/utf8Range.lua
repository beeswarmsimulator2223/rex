-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.utf8Range
-- Decompile time: 1.86 ms

local function slice(a1, a2, a3) -- Line: 31; types: a1: string, a2: number, a3: number
    local v1 = utf8.len(a1)

    if v1 == nil then
        return nil
    end

    if a3 < a2 then
        return ""
    end

    if not (a2 < 1) and not (v1 < a3) then
        local v2 = utf8.offset(a1, a2)

        if v2 == nil then
            return nil
        end

        local v3 = utf8.offset(a1, a3 + 1)

        if v3 ~= nil then
            return (string.sub(a1, v2, v3 - 1))
        end

        return (string.sub(a1, v2))
    end

    return nil
end

return {
    splice = function(a1, a2, a3, a4) -- Line: 5; types: a1: string, a2: number, a3: number, a4: string
        local v1 = utf8.len(a1)
        local v2 = utf8.len(a4)

        if v1 ~= nil and v2 ~= nil then
            if not (a2 < 1) and not (a3 < a2) and not (v1 < a3) then
                local v3 = utf8.offset(a1, a2)

                if v3 == nil then
                    return nil, nil
                end

                local v4 = utf8.offset(a1, a3 + 1)

                return (string.sub(a1, 1, v3 - 1))
                    .. a4 .. (if v4 == nil then "" else string.sub(a1, v4)), a2 + v2
            end

            return nil, nil
        end

        return nil, nil
    end,
    slice = slice,
    charAt = function(a1, a2) -- Line: 54; upvalues: slice (val); types: a1: string, a2: number
        return (slice(a1, a2, a2))
    end,
}