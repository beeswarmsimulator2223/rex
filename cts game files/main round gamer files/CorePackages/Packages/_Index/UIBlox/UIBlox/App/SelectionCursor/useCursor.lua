-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.SelectionCursor.useCursor
-- Decompile time: 0.52 ms

local Parent = script.Parent.Parent.Parent.Parent
require(Parent.React)

local useCursor = require(Parent.Foundation).Hooks.useCursor

return function(a1, a2, a3) -- Line: 7; upvalues: useCursor (val); types: a1: userdata?, a2: number?, a3: number?
    return useCursor({radius = a1, offset = a2, borderWidth = a3})
end