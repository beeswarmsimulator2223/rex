-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionImage.useSelectionCursor
-- Decompile time: 0.56 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local Parent_7 = script.Parent.Parent.Parent
local useCursor = require(Parent_4.Foundation).Hooks.useCursor
local mapCursorType = require(Parent_7.App.SelectionCursor.mapCursorType)

return function(a1) -- Line: 14; upvalues: useCursor (val), mapCursorType (val)
    return useCursor(mapCursorType(a1, true))
end