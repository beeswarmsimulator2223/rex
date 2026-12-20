-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Utils.joinPhrase
-- Decompile time: 3.19 ms

local function isSpaceByte(a1) -- Line: 10; types: a1: number?
    local v1 = true

    if a1 ~= 32 then
        v1 = false

        if a1 ~= nil then
            v1 = false

            if a1 >= 9 then
                v1 = a1 <= 13
            end
        end
    end

    return v1
end

local function isBlank(a1) -- Line: 14; types: a1: string
    return string.find(a1, "%S") == nil
end

local function trim(a1) -- Line: 22; types: a1: string
    local v1 = string.byte(a1, 1)
    local v2 = true

    if v1 ~= 32 then
        v2 = false

        if v1 ~= nil then
            v2 = false

            if v1 >= 9 then
                v2 = v1 <= 13
            end
        end
    end

    if not v2 then
        v1 = string.byte(a1, -1)
        v2 = true

        if v1 ~= 32 then
            v2 = false

            if v1 ~= nil then
                v2 = false

                if v1 >= 9 then
                    v2 = v1 <= 13
                end
            end
        end

        if not v2 then
            return a1
        end
    end

    if string.find(a1, "%S") == nil then
        return ""
    end

    return string.match(a1, "^%s*(.*%S)") or ""
end

return function(a1, a2) -- Line: 34; types: a1: string, a2: string
    local v1
    local v2 = string.byte(a2, 1)
    local v3 = true

    if v2 ~= 32 then
        v3 = false

        if v2 ~= nil then
            v3 = false

            if v2 >= 9 then
                v3 = v2 <= 13
            end
        end
    end

    if v3 then
        v1 = not (string.find(a2, "%S") == nil) and string.match(a2, "^%s*(.*%S)") or ""
    else
        v2 = string.byte(a2, -1)
        v3 = true

        if v2 ~= 32 then
            v3 = false

            if v2 ~= nil then
                v3 = false

                if v2 >= 9 then
                    v3 = v2 <= 13
                end
            end
        end

        v1 = if v3 then
            not (string.find(a2, "%S") == nil) and string.match(a2, "^%s*(.*%S)") or ""
        else
            a2
    end

    if v1 == "" then
        return a1
    end

    if a1 ~= "" then
        v2 = string.byte(a1, -1)
        v3 = true

        if v2 ~= 32 then
            v3 = false

            if v2 ~= nil then
                v3 = false

                if v2 >= 9 then
                    v3 = v2 <= 13
                end
            end
        end

        if not v3 then
            return a1 .. " " .. v1
        end
    end

    return a1 .. v1
end