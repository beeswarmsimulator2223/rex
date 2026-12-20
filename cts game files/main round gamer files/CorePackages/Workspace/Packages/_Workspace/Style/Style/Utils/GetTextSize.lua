-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.Utils.GetTextSize
-- Decompile time: 1.62 ms

local Parent = (script:FindFirstAncestor("Style")).Parent
local GetTextSize = require(Parent.UIBlox).Core.Text.GetTextSize
local u15 = Vector2.new(2, 2)

return function(a1, a2, a3, a4, a5)
    -- Line: 18
    -- upvalues: GetTextSize (val), u15 (val)
    -- types: a1: string, a2: number, a4: userdata, a5: table?
    local v1 = GetTextSize(a1, a2, a3, a4)

    if a5 ~= nil and a5.addTemporaryPadding == false then
        return v1 - u15
    end

    return v1
end