-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.thoughtHeading
-- Decompile time: 8.93 ms

local u1 = {
    {192, 591},
    {880, 1023},
    {1024, 1327},
    {1424, 1535},
    {1536, 1791},
    {3584, 3711},
    {12352, 12543},
    {13312, 19903},
    {19968, 40959},
    {44032, 55215},
}

local function isWordCodepoint(a1) -- Line: 42; upvalues: u1 (val); types: a1: number
    if a1 < 128 then
        return string.find(string.char(a1), "[%w_]") ~= nil
    end

    if a1 ~= 215 and a1 ~= 247 then
        for i, j in u1 do
            if j[1] <= a1 and a1 <= j[2] then
                return true
            end
        end

        return false
    end

    return false
end

local function isWordBefore(a1, a2, a3)
    -- Line: 60
    -- upvalues: isWordCodepoint (val)
    -- types: a1: string, a2: number, a3: boolean
    if a2 <= 1 then
        return false
    end

    if not a3 then
        return string.find(string.sub(a1, a2 - 1, a2 - 1), "[%w_]") ~= nil
    end

    local v1 = utf8.offset(a1, -1, a2)
    local v2 = false

    if v1 ~= nil then
        v2 = isWordCodepoint(utf8.codepoint(a1, v1))
    end

    return v2
end

local function isWordAt(a1, a2, a3)
    -- Line: 71
    -- upvalues: isWordCodepoint (val)
    -- types: a1: string, a2: number, a3: boolean
    if #a1 < a2 then
        return false
    end

    if not a3 then
        return string.find(string.sub(a1, a2, a2), "[%w_]") ~= nil
    end

    return (isWordCodepoint(utf8.codepoint(a1, a2)))
end

local function stripEmphasis(a1, a2)
    -- Line: 84
    -- upvalues: isWordBefore (val), isWordCodepoint (val)
    -- types: a1: string, a2: string
    local v1, v2, v3, v4
    local v5 = utf8.len(a1) ~= nil
    local v6 = ("%*+([^%*%%s][^%*]-)%*+"):format(a2, a2, a2, a2)
    local v7 = {}
    local v8 = 1
    local v9 = a1

    while true do
        v2, v3, v4 = string.find(v9, v6, v8)

        if v2 == nil or v3 == nil or v4 == nil then
            break
        end

        if isWordBefore(v9, v2, v5) then
            table.insert(v7, (string.sub(v9, v8, v2)))

            v8 = v2 + 1
        else
            v1 = v3 + 1

            if not (if #v9 < v1 then
                false
            else
                if v5 then
                    isWordCodepoint(utf8.codepoint(v9, v1))
                else
                    string.find(string.sub(v9, v1, v1), "[%w_]") ~= nil) then
                table.insert(v7, (string.sub(v9, v8, v2 - 1)))
                table.insert(v7, v4)

                v8 = v3 + 1
            else
                table.insert(v7, (string.sub(v9, v8, v2)))

                v8 = v2 + 1
            end
        end
    end

    table.insert(v7, (string.sub(v9, v8)))

    return table.concat(v7)
end

local function cleanThoughtBody(a1) -- Line: 110; upvalues: stripEmphasis (val); types: a1: string
    local v1 = string.gsub(a1, "\r\n", "\n")
    local u6 = {}
    v1 = string.gsub(
        v1,
        "`([^`]+)`",
        function(a1) -- Line: 115; upvalues: u6 (val); types: a1: string
            table.insert(u6, a1)
            return (("\001%*\002"):format(#u6))
        end
    )
    v1 = string.gsub(v1, "%*%*", "")
    v1 = stripEmphasis(v1, "_")
    v1 = stripEmphasis(v1, "%*")
    v1 = string.gsub(
        v1,
        "\001(%d+)\002",
        function(a1) -- Line: 122; upvalues: u6 (val); types: a1: string
            return u6[tonumber(a1)]
        end
    )
    v1 = string.gsub(v1, "`", "")
    v1 = string.gsub(v1, "\n\n\n+", "\n\n")

    return (string.match(v1, "^%s*(.-)%s*$"))
end

return {
    getThoughtHeading = function(a1) -- Line: 5
        if typeof(a1) ~= "string" then
            return nil
        end

        local v1 = string.match(a1, "^%s*%*%*([^\r\n]-)%*%*")

        if v1 == nil then
            return nil
        end

        local v2 = string.match(v1, "^%s*(.-)%s*$")

        if v2 == "" then
            return nil
        end

        return (string.sub(v2, 1, (utf8.offset(v2, 81) or #v2 + 1) - 1))
    end,
    splitThought = function(a1) -- Line: 132; upvalues: cleanThoughtBody (val); types: a1: string
        local v1, v2 = string.match(a1, "^%s*%*%*([^\r\n]-)%*%*(.*)$")
        local v3 = if v1 == nil then "" else cleanThoughtBody(v1)

        if v2 ~= nil and v3 ~= "" then
            return {title = v3, body = cleanThoughtBody(v2)}
        end

        return {body = cleanThoughtBody(a1)}
    end,
}