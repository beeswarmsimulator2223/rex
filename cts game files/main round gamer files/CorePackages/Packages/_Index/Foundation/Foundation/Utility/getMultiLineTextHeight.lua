-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getMultiLineTextHeight
-- Decompile time: 1.34 ms

local Foundation = script:FindFirstAncestor("Foundation")
local FontScales = require(Foundation.Components.Text.FontScales)

return function(a1, a2, a3) -- Line: 5; upvalues: FontScales (val); types: a1: number, a2: number, a3: number
    if not (a1 <= 0) and not (a2 <= 0) then
        if a3 <= 1 then
            a3 = 1
        end

        local v1 = math.floor(a1)
        local v2 = 0
        local v3 = FontScales[Font.fromEnum(Enum.Font.BuilderSans).Family]

        if v3 ~= nil then
            v2 = (v1 / v3 * (a3 * v3) - v1) / 2
        end

        local v4 = math.ceil((a2 - 1) * a3 * v1)
        local v5 = if not (v2 >= 1) then math.floor(v2) else math.ceil(v2)

        return v4 + v1 + v5
    end

    return 0
end