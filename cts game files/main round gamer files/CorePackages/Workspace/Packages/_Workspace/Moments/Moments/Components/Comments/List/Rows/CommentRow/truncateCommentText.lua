-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.truncateCommentText
-- Decompile time: 2.55 ms

local Moments = script:FindFirstAncestor("Moments")
local escapeRichText = require(Moments.Utils.escapeRichText)

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: escapeRichText (val)
    -- types: a1: string, a2: string, a3: number, a4: function
    local v1, v2

    if a4(escapeRichText(a1)) <= a3 then
        return nil
    end

    local u74 = {}

    for i, j in utf8.graphemes(a1) do
        table.insert(u74, j)
    end

    local function candidate(a1_2)
        -- Line: 26
        -- upvalues: a1 (val), u74 (val), escapeRichText (upval), a2 (val)
        -- types: a1_2: number
        local v1 = if not (a1_2 > 0) then "" else string.sub(a1, 1, u74[a1_2])
        return (escapeRichText((string.gsub(v1, "%s+$", "")))) .. a2
    end

    local v3 = 0
    local v4 = #u74 - 1

    while v3 < v4 do
        v2 = (v3 + v4 + 1) // 2
        v1 = if not (v2 > 0) then "" else string.sub(a1, 1, u74[v2])

        if not (a4((escapeRichText((string.gsub(v1, "%s+$", "")))) .. a2) <= v5) then
            v4 = v2 - 1
        else
            v3 = v2
        end
    end

    local v6 = if not (v3 > 0) then "" else string.sub(a1, 1, u74[v3])

    return (escapeRichText((string.gsub(v6, "%s+$", "")))) .. a2
end