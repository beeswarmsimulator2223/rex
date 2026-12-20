-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Composer.normalizeCommentText
-- Decompile time: 5.17 ms

local u0 = {
    [10] = true,
    [11] = true,
    [12] = true,
    [13] = true,
    [133] = true,
    [8232] = true,
    [8233] = true,
}
local u10 = {
    [9] = true,
    [32] = true,
    [160] = true,
    [5760] = true,
    [8192] = true,
    [8193] = true,
    [8194] = true,
    [8195] = true,
    [8196] = true,
    [8197] = true,
    [8198] = true,
    [8199] = true,
    [8200] = true,
    [8201] = true,
    [8202] = true,
    [8239] = true,
    [8287] = true,
    [12288] = true,
}
local u44 = {[6158] = true, [8203] = true, [8288] = true, [65279] = true}

local function normalizeAsciiWhitespace(a1) -- Line: 48; types: a1: string
    return (string.gsub(
        string.gsub(
            string.gsub(
                a1,
                "%s+",
                function(a1) -- Line: 49; types: a1: string
                    if string.find(a1, "[\n\011\012\r]") then
                        return "\n"
                    end

                    return " "
                end
            ),
            "^[ \n]",
            ""
        ),
        "[ \n]$",
        ""
    ))
end

return function(a1)
    -- Line: 57
    -- upvalues: normalizeAsciiWhitespace (val), u0 (val), u10 (val), u44 (val)
    -- types: a1: string
    local v1, v2

    if utf8.len(a1) == nil then
        return (normalizeAsciiWhitespace(a1))
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in utf8.codes(a1) do
        v2 = u0[j] == true
        v1 = u10[j] == true

        if v2 or v1 or u44[j] == true then
            if v4 ~= nil then
                table.insert(v3, (string.sub(v6, v4, i - 1)))

                v4 = nil
            end

            if v2 then
                v5 = "\n"
            elseif not v1 then
                if v5 == nil then
                    v5 = ""
                end
            elseif v5 ~= "\n" then
                v5 = " "
            elseif v5 == nil then
                v5 = ""
            end
        elseif v4 == nil then
            if v5 ~= nil and #v3 > 0 then
                table.insert(v3, v5)
            end

            v5 = nil
            v4 = i
        end
    end

    if v4 ~= nil then
        table.insert(v3, (string.sub(v6, v4)))
    end

    return table.concat(v3)
end