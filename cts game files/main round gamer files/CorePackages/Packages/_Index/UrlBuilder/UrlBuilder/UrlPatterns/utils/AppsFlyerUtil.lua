-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.utils.AppsFlyerUtil
-- Decompile time: 1.99 ms

local u0 = {}

function u0.replaceNewlines(a1, a2) -- Line: 18
    local v1 = a2 or " "
    return ((a1:gsub("\r\n", v1)):gsub("\r", v1)):gsub("\n", v1)
end

function u0.truncateLength(a1, a2) -- Line: 33
    local v1
    local v2 = a2 or 140

    if a1:len() <= v2 then
        return a1
    end

    local v3 = ""
    local v4 = ("..."):len()

    for i, j in utf8.graphemes(a1) do
        v1 = a1:sub(i, j)

        if v2 < (v3:len()) + v1:len() + v4 then
            break
        end

        v3 = v3 .. v1
    end

    local v5, v6 = v3:gsub("%s+%S-$", "...", 1)

    if v6 > 0 then
        return v5
    end

    return v3 .. "..."
end

function u0.sanitizeDescription(a1) -- Line: 73; upvalues: u0 (val)
    return (u0.truncateLength((u0.replaceNewlines(a1))))
end

return u0