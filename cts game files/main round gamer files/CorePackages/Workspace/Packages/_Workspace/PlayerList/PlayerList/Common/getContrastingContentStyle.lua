-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.getContrastingContentStyle
-- Decompile time: 6.28 ms

local Parent = script.Parent.Parent.Parent
local blendColors = require(Parent.Foundation).Utility.blendColors

return function(a1, a2, a3, a4, a5)
    -- Line: 20
    -- upvalues: blendColors (val)
    -- types: a1: userdata, a2: number, a3: table, a4: table, a5: table
    local v1 = blendColors(
        {Color3 = a3.Color3, Transparency = a3.Transparency},
        {Color3 = a1, Transparency = a2}
    )
    local Color3 = a4.Color3

    if v1.Color3:GetContrastingColor(Color3, a5.Color3) == Color3 then
        return a4
    end

    return a5
end