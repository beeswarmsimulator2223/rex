-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Utils.computeNameColor
-- Decompile time: 1.55 ms

local u0 = {}
local v1 = Color3.new(0.9921568627450981, 0.1607843137254902, 0.2627450980392157)
local v2 = Color3.new(0.00392156862745098, 0.6352941176470588, 1)
local v3 = Color3.new(0.00784313725490196, 0.7215686274509804, 0.3411764705882353)
u0[1] = v1
u0[2] = v2
u0[3] = v3
u0[4] = BrickColor.new("Alder").Color
u0[5] = BrickColor.new("Bright orange").Color
u0[6] = BrickColor.new("Bright yellow").Color
u0[7] = BrickColor.new("Light reddish violet").Color
u0[8] = BrickColor.new("Brick yellow").Color

local function HashNameToColor(a1) -- Line: 13; types: a1: string
    local v1, v2
    local v3 = 0
    local v4 = #a1
    local v5 = a1

    for i = 1, v4 do
        v1 = string.byte((string.sub(v5, i, i)))
        v2 = #v5 - i + 1

        if #v5 % 2 == 1 then
            v2 = v2 - 1
        end

        if 2 <= v2 % 4 then
            v1 = -v1
        end

        v3 = v3 + v1
    end

    return v3
end

return function(a1) -- Line: 31; upvalues: u0 (val), HashNameToColor (val); types: a1: string
    return u0[(HashNameToColor(a1) + 0) % #u0 + 1]
end