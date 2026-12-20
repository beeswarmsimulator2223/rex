-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.highlightMatchedText
-- Decompile time: 3.14 ms

local u0 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;",
    ["\""] = "&quot;",
    ["'"] = "&apos;",
}

local function escape(a1) -- Line: 17; upvalues: u0 (val); types: a1: string
    return (string.gsub(a1, "[&<>\"']", u0))
end

local function findMatchStart(a1, a2) -- Line: 24; types: a1: string, a2: string
    local v1 = string.find(a1, a2, 1, true)
    local v2 = v1

    while v2 ~= nil do
        if v2 ~= 1 and string.match(string.sub(a1, v2 - 1, v2 - 1), "%w") ~= nil then
            v2 = string.find(a1, a2, v2 + 1, true)
            continue
        end

        return v2
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 36
    -- upvalues: u0 (val), findMatchStart (val)
    -- types: a1: string, a2: string?, a3: userdata
    if a2 ~= nil and a2 ~= "" then
        local v1 = findMatchStart(string.lower(a1), string.lower(a2))

        if v1 == nil then
            return (string.gsub(a1, "[&<>\"']", u0))
        end

        local v2 = v1 + #a2 - 1
        local u25 = ("<font color=\"#%*\">"):format((a3:ToHex()))

        local function muted(a1) -- Line: 51; upvalues: u25 (val), u0 (upval); types: a1: string
            if a1 == "" then
                return ""
            end

            return (("%*%*</font>"):format(u25, (string.gsub(a1, "[&<>\"']", u0))))
        end

        local v3 = string.sub(a1, 1, v1 - 1)
        local v4 = if v3 ~= "" then
            ("%*%*</font>"):format(u25, (string.gsub(v3, "[&<>\"']", u0)))
        else
            ""
        v3 = ("<b>%*</b>"):format((string.gsub(string.sub(a1, v1, v2), "[&<>\"']", u0)))
        local v5 = string.sub(a1, v2 + 1)

        return v4
            .. v3
                .. (if v5 ~= "" then
                    ("%*%*</font>"):format(u25, (string.gsub(v5, "[&<>\"']", u0)))
                else
                    "")
    end

    return (string.gsub(a1, "[&<>\"']", u0))
end