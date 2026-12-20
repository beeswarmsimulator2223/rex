-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionCursor.mapCursorType
-- Decompile time: 1.01 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local CursorType = require(Parent_4.Foundation).Enums.CursorType

return function(a1, a2) -- Line: 5; upvalues: CursorType (val); types: a2: boolean?
    local v1 = tostring(a1)
    local gsub = string.gsub

    return CursorType[(gsub(v1, if not a2 then "CursorType%." else "CursorKind%.", ""))]
end