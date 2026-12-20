-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Text
-- Decompile time: 6.80 ms

local TextService = game:GetService("TextService")
local u5 = {}
u5.PADDING = Vector2.new(2, 2)

function u5.GetTextBounds(a1, a2, a3, a4) -- Line: 12; upvalues: TextService (val), u5 (val)
    return (TextService:GetTextSize(a1, a3, a2, a4)) + u5.PADDING
end

function u5.GetTextWidth(a1, a2, a3) -- Line: 16; upvalues: u5 (val)
    return u5.GetTextBounds(a1, a2, a3, Vector2.new(10000, 10000)).X
end

function u5.GetTextHeight(a1, a2, a3, a4) -- Line: 20; upvalues: u5 (val)
    return u5.GetTextBounds(a1, a2, a3, Vector2.new(a4, 10000)).Y
end

function u5.Truncate(a1, a2, a3, a4, a5) -- Line: 25; upvalues: u5 (val)
    local v1

    if not (a4 < u5.GetTextWidth(a1, a2, a3)) then
        return a1
    end

    local v2 = ""

    for i, j in utf8.graphemes(a1) do
        v1 = (string.sub(a1, 1, j)) .. (a5 or "")

        if a4 < u5.GetTextWidth(v1, a2, a3) then
            return v2
        end

        v2 = v1
    end

    return ""
end

function u5.TruncateTextLabel(a1, a2) -- Line: 45; upvalues: u5 (val)
    a1.Text = u5.Truncate(a1.Text, a1.Font, a1.TextSize, a1.AbsoluteSize.X, a2)
end

function u5.Trim(a1) -- Line: 51
    if type(a1) ~= "string" then
        error(string.format("Text.Trim called on non-string type %s.", (type(a1))), 2)
    end

    return (a1:gsub("^%s*(.-)%s*$", "%1"))
end

function u5.RightTrim(a1) -- Line: 59
    if type(a1) ~= "string" then
        error(string.format("Text.RightTrim called on non-string type %s.", (type(a1))), 2)
    end

    return (a1:gsub("%s+$", ""))
end

function u5.LeftTrim(a1) -- Line: 67
    if type(a1) ~= "string" then
        error(string.format("Text.LeftTrim called on non-string type %s.", (type(a1))), 2)
    end

    return (a1:gsub("^%s+", ""))
end

function u5.SpaceNormalize(a1) -- Line: 75
    if type(a1) ~= "string" then
        error(string.format("Text.SpaceNormalize called on non-string type %s.", (type(a1))), 2)
    end

    return (((a1:gsub("%s+", " ")):gsub("^%s+", "")):gsub("%s+$", ""))
end

function u5.Split(a1, a2) -- Line: 83
    local v1, v2

    if type(a1) ~= "string" then
        error(string.format("Text.Split called on non-string type %s.", (type(a1))), 2)
    elseif type(a2) ~= "string" then
        error(string.format("Text.Split called with a pattern that is non-string type %s.", (type(a2))), 2)
    elseif a2 == "" then
        error("Text.Split called with an empty pattern.", 2)
    end

    local v3 = {}
    local v4 = 1

    while true do
        v1, v2 = string.find(a1, a2, v4, true)

        if not v1 or not v2 then
            break
        end

        table.insert(v3, (string.sub(a1, v4, v1 - 1)))

        v4 = v2 + 1
    end

    table.insert(v3, (string.sub(a1, v4, (string.len(a1)))))

    return v3
end

return u5