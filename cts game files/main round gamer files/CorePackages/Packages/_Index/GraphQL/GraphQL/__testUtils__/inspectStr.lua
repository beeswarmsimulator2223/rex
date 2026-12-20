-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.__testUtils__.inspectStr
-- Decompile time: 1.96 ms

local HttpService = game:GetService("HttpService")

local function replaceLeadingQuote(a1) -- Line: 11
    local v1 = string.gsub(a1, "\n\"", "\n`")

    if v1.sub(v1, 1, 1) == "\"" then
        return "`" .. string.sub(v1, 2)
    end

    return v1
end

local function replaceTrailingQuote(a1) -- Line: 19
    local v1 = string.gsub(a1, "\"\n", "`\n")

    if v1.sub(v1, -1) == "\"" then
        return (string.sub(v1, 1, -2)) .. "`"
    end

    return v1
end

return {
    inspectStr = function(a1) -- Line: 30; upvalues: HttpService (val); types: a1: string
        if a1 == nil then
            return "nil"
        end

        local v1 = string.gsub(HttpService:JSONEncode(a1), "\n\"", "\n`")
        local v2 = string.gsub(if v1.sub(v1, 1, 1) ~= "\"" then v1 else "`" .. string.sub(v1, 2), "\"\n", "`\n")

        return (string.gsub(string.gsub(if v2.sub(v2, -1) ~= "\"" then v2 else (string.sub(v2, 1, -2)) .. "`", "\\\"", "\""), "\\\\", "\\"))
    end,
}