-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.valueToString
-- Decompile time: 2.78 ms

local valueToString
local Parent = script.Parent.Parent
local Cryo = require(Parent.Parent.Cryo)
local getFFlagUGCValidationEyebrowEyelashSupport = require(Parent.flags.getFFlagUGCValidationEyebrowEyelashSupport)
local u16 = game:DefineFastFlag("UGCValidationValueToStringVector3Precision", false)

local function round(a1, a2) -- Line: 9
    local v1 = 10 ^ (a2 or 0)
    return math.floor(a1 * v1 + 0.5) / v1
end

function valueToString(a1)
    -- Line: 14
    -- upvalues: Cryo (val), u16 (val), getFFlagUGCValidationEyebrowEyelashSupport (val), valueToString (val)
    local v1 = typeof(a1)

    if a1 == Cryo.None then
        return "not defined"
    end

    if v1 == "Vector3" then
        return string.format(if not u16 then "%d, %d, %d" else "%g, %g, %g", math.floor(a1.X * 100 + 0.5) / 100, math.floor(a1.Y * 100 + 0.5) / 100, math.floor(a1.Z * 100 + 0.5) / 100)
    end

    if v1 == "Color3" then
        return string.format("%d, %d, %d", math.floor(a1.r * 255), math.floor(a1.g * 255), (math.floor(a1.b * 255)))
    end

    if getFFlagUGCValidationEyebrowEyelashSupport() and v1 == "table" and a1[1] ~= nil then
        local v2 = tostring(a1[1])
        local v3 = #a1

        for i = 2, v3 do
            v2 = v2 .. ", " .. valueToString(a1[i])
        end

        return v2
    end

    return (tostring(a1))
end

return valueToString