-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.matchPromptChip
-- Decompile time: 9.32 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local u9 = {"‘", "’"}
local u12 = {
    "。",
    "、",
    "，",
    "！",
    "？",
    "：",
    "；",
    "「",
    "」",
    "『",
    "』",
    "（",
    "）",
    "…",
    "・",
    "“",
    "”",
    "„",
    "‚",
    "«",
    "»",
}
local u34 = {"–", "—", "¿", "¡", "،", "؛", "؟", "۔", "।", "॥", ";", "·", "։"}
local u48 = {
    [376] = 255,
    [902] = 940,
    [904] = 941,
    [905] = 942,
    [906] = 943,
    [908] = 972,
    [910] = 973,
    [911] = 974,
}
local u65 = {{256, 303}, {306, 311}, {330, 375}, {1120, 1153}, {1162, 1215}, {1232, 1327}, {7840, 7929}}
local u87 = {{313, 328}, {377, 382}, {1217, 1230}}
local u97 = {
    {65, 90, 32},
    {192, 214, 32},
    {216, 222, 32},
    {913, 929, 32},
    {931, 937, 32},
    {1024, 1039, 80},
    {1040, 1071, 32},
}

local function lowerCodepoint(a1)
    -- Line: 94
    -- upvalues: u48 (val), u97 (val), u65 (val), u87 (val)
    -- types: a1: number
    local v1 = u48[a1]

    if v1 ~= nil then
        return v1
    end

    for i, j in u97 do
        if j[1] <= a1 and a1 <= j[2] then
            return a1 + j[3]
        end
    end

    for k, n in u65 do
        if n[1] <= a1 and a1 <= n[2] then
            if a1 % 2 == 0 then
                return a1 + 1
            end

            return a1
        end
    end

    for m, i5 in u87 do
        if i5[1] <= a1 and a1 <= i5[2] then
            if a1 % 2 == 1 then
                return a1 + 1
            end

            return a1
        end
    end

    return a1
end

local function lower(a1) -- Line: 117; upvalues: lowerCodepoint (val); types: a1: string
    local u3 = string.lower(a1)
    local success, err = pcall(function() -- Line: 120; upvalues: u3 (val), lowerCodepoint (upval)
        local v1 = {}

        for i, j in utf8.codes(u3) do
            table.insert(v1, (utf8.char((lowerCodepoint(j)))))
        end

        return table.concat(v1)
    end)

    if success then
        return err
    end

    return u3
end

local function normalize(a1)
    -- Line: 130
    -- upvalues: lowerCodepoint (val), u9 (val), u12 (val), u34 (val)
    -- types: a1: string
    local u3 = string.lower(a1)
    local success, err = pcall(function() -- Line: 120; upvalues: u3 (val), lowerCodepoint (upval)
        local v1 = {}

        for i, j in utf8.codes(u3) do
            table.insert(v1, (utf8.char((lowerCodepoint(j)))))
        end

        return table.concat(v1)
    end)
    local v1 = if not success then u3 else err

    for i, j in u9 do
        v1 = string.gsub(v1, j, "'")
    end

    v1 = string.gsub(
        v1,
        "[%p]",
        function(a1) -- Line: 136; types: a1: string
            if a1 == "'" then
                return ""
            end

            return " "
        end
    )

    for k, n in u12 do
        v1 = string.gsub(v1, n, "")
    end

    for m, i5 in u34 do
        v1 = string.gsub(v1, i5, " ")
    end

    v1 = string.gsub(v1, "%s+", " ")

    return (string.gsub(v1, "^ ?(.-) ?$", "%1"))
end

return function(a1, a2) -- Line: 152; upvalues: normalize (val); types: a1: string, a2: table
    local v1 = normalize(a1)

    if v1 == "" then
        return nil
    end

    for i, j in a2 do
        if normalize(j.value) == v1 then
            return j
        end
    end

    return nil
end