-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GetWrappedTextWithIcon
-- Decompile time: 0.84 ms

local GetTextSize = require(script.Parent.GetTextSize)
return function(a1, a2, a3, a4, a5) -- Line: 16; upvalues: GetTextSize (val)
    local v1 = (GetTextSize("  ", a2, a3, Vector2.new(0, 0)))
        - (GetTextSize(" ", a2, a3, (Vector2.new(0, 0))))
    return (string.rep(" ", (math.ceil((a4 + a5) / v1.X)))) .. a1
end