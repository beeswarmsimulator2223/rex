-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalTextInput.truncateTextToCursor
-- Decompile time: 2.31 ms

local function charAt(a1, a2) -- Line: 10; types: a1: string, a2: number
    return a1:sub(a2, a2)
end

return function(a1) -- Line: 27; types: a1: userdata
    local CursorPosition = a1.CursorPosition

    if CursorPosition == -1 then
        return ""
    end

    local Text = a1.Text
    local v1 = CursorPosition
        + a1.AbsoluteSize.X / (a1.TextSize * a1.LineHeight / 1.4)
    local v2 = string.find(Text, "[ \t\012\011]", CursorPosition)
    v2 = math.min((string.find(Text, "\n", CursorPosition) or (1 / 0)) - 1, v2 or (1 / 0), #Text)
    local v3 = (Text:sub(CursorPosition, CursorPosition)):match("\n")

    if v3 then
        local v4 = CursorPosition - 1
        v3 = (Text:sub(v4, v4)):match("\n") or CursorPosition == 1
    end

    if v3 then
        v2 = CursorPosition - 1
    elseif v1 < v2 then
        v2 = CursorPosition
    end

    return utf8.char(utf8.codepoint(Text, 1, v2))
end