-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.getLoadingIconSize
-- Decompile time: 2.48 ms

local Parent = script.Parent.Parent.Parent
local IconSize = require(Parent.Foundation).Enums.IconSize

return function(a1, a2) -- Line: 15; upvalues: IconSize (val); types: a1: userdata?
    local v1

    if a1 == nil then
        return nil
    end

    local Offset = a1.Y.Offset

    if 0 < a1.Y.Scale and Offset <= 0 then
        return IconSize.Large
    end

    local v2 = {
        {IconSize.XSmall, a2.Size.Size_200},
        {IconSize.Small, a2.Size.Size_400},
        {IconSize.Medium, a2.Size.Size_900},
        {IconSize.Large, a2.Size.Size_1200},
    }
    local v3 = v2[1][1]
    local v4 = math.abs(Offset - v2[1][2])
    local v5 = #v2

    for i = 2, v5 do
        v1 = math.abs(Offset - v2[i][2])

        if v1 < v4 then
            v3 = v2[i][1]
            v4 = v1
        end
    end

    return v3
end