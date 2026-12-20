-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Measure.measureText
-- Decompile time: 3.94 ms

local Parent = (script:FindFirstAncestor("RecycledInlineLayout")).Parent
local MarkdownCore = require(Parent.MarkdownCore)
local TextService = game:GetService("TextService")
local u14 = {}
local u15 = 0

local function fontKey(a1) -- Line: 14; types: a1: userdata?
    if a1 == nil then
        return ""
    end

    return (("%*|%*|%*"):format(a1.Family, a1.Weight.Value, a1.Style.Value))
end

local function approximate(a1, a2, a3) -- Line: 23; types: a1: string, a2: number, a3: boolean?
    if a3 then
        a1 = string.gsub(string.gsub(a1, "<[^>]*>", ""), "&#?%w+;", "x")
    end

    return Vector2.new((utf8.len(a1) or #a1) * a2 * 0.5, a2)
end

local function measure(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: MarkdownCore (val), approximate (val), TextService (val)
    -- types: a1: string, a2: userdata?, a3: number, a4: boolean?
    if MarkdownCore.Utils.isCli() then
        return approximate(a1, a3, a4)
    end

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = a1
    GetTextBoundsParams.Size = a3
    GetTextBoundsParams.RichText = a4 == true

    if a2 ~= nil then
        GetTextBoundsParams.Font = a2
    end

    local success, err = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)

    if success then
        return err
    end

    GetTextBoundsParams.RichText = false

    return TextService:GetTextBoundsAsync(GetTextBoundsParams)
end

return function(a1, a2, a3, a4)
    -- Line: 49
    -- upvalues: u14 (val), u15 (ref), measure (val)
    -- types: a1: string, a3: number, a4: boolean?
    if typeof(a2) == "EnumItem" then
        a2 = Font.fromEnum(a2)
    end

    local v1 = ("%*|%*|%*|%*"):format(a3, if not a4 then 0 else 1, if a2 ~= nil then ("%*|%*|%*"):format(a2.Family, a2.Weight.Value, a2.Style.Value) else "", a1)
    local v2 = u14[v1]

    if v2 then
        return v2
    end

    if u15 >= 4096 then
        table.clear(u14)

        u15 = 0
    end

    local v3 = measure(a1, a2, a3, a4)
    u14[v1] = v3
    u15 = u15 + 1

    return v3
end