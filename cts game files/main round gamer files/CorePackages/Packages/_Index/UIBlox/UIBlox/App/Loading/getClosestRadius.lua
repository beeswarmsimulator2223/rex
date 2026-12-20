-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Loading.getClosestRadius
-- Decompile time: 1.47 ms

local Parent_3 = script.Parent.Parent.Parent.Parent
local Radius = require(Parent_3.Foundation).Enums.Radius

return function(a1, a2) -- Line: 9; upvalues: Radius (val); types: a2: userdata?
    if a2 and a2 ~= UDim.new(0, 0) then
        local v1

        if 0.5 <= a2.Scale then
            return Radius.Circle
        end

        local v2 = nil
        local v3 = (1 / 0)
        local v4 = {[Radius.None] = 0, [Radius.XSmall] = 2}
        v4[Radius.Small] = a1.Small
        v4[Radius.Medium] = a1.Medium
        v4[Radius.Large] = a1.XLarge
        v4[Radius.Circle] = a1.Circle

        for i, j in v4 do
            v1 = math.abs(a2.Offset - j)

            if v1 < v3 then
                v3 = v1
                v2 = i
            end
        end

        return v2
    end

    return Radius.None
end