-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Color
-- Decompile time: 1.76 ms

local u0 = {}

function u0.RgbFromHex(a1) -- Line: 3
    local v1 = false

    if a1 >= 0 then
        v1 = a1 <= 16777215
    end

    assert(v1, "RgbFromHex: Out of range")

    local v2 = a1 % 256
    local v3 = (a1 - v2) / 256
    v1 = v3 % 256

    return (v3 - v1) / 256, v1, v2
end

function u0.Color3FromHex(a1) -- Line: 15; upvalues: u0 (val)
    return Color3.fromRGB(u0.RgbFromHex(a1))
end

return u0