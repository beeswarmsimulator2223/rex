-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionCursor.useCursorByType
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent.Parent.Parent
local useCursor = require(Parent.Foundation).Hooks.useCursor

require(Parent.React)

local mapCursorType = require(script.Parent.mapCursorType)

return function(a1) -- Line: 8; upvalues: useCursor (val), mapCursorType (val)
    return useCursor(mapCursorType(a1))
end