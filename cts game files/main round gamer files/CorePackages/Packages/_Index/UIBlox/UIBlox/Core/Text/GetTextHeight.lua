-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GetTextHeight
-- Decompile time: 0.54 ms

local GetTextSize = require(script.Parent.GetTextSize)
return function(a1, a2, a3, a4, a5)
    -- Line: 6
    -- upvalues: GetTextSize (val)
    -- types: a1: string, a3: number, a4: number, a5: number?
    return GetTextSize(a1, a3, a2, (Vector2.new(a4, (math.min(10000, a5 or 10000))))).Y
end