-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.CFrameUtils
-- Decompile time: 1.36 ms

local Parent_2 = script.Parent.Parent
local valueToString = require(script.Parent.valueToString)
local floatEquals = require(Parent_2.util.floatEquals)

return {
    fuzzyEq = function(a1, a2, a3) -- Line: 7; upvalues: floatEquals (val); types: a1: userdata, a2: userdata, a3: number?
        local Components_21, Components_22, Components, Components_2, Components_3, Components_4, Components_5,
            Components_6, Components_7, Components_8, Components_9, Components_10 = a1:GetComponents()
        local Components_23, Components_24, Components_11, Components_12, Components_13, Components_14, Components_15,
            Components_16, Components_17, Components_18, Components_19, Components_20 = a2:GetComponents()

        return floatEquals(Components_21, Components_23, a3)
            and floatEquals(Components_22, Components_24, a3)
                and floatEquals(Components, Components_11, a3)
                    and floatEquals(Components_2, Components_12, a3)
                        and floatEquals(Components_3, Components_13, a3)
                            and floatEquals(Components_4, Components_14, a3)
                                and floatEquals(Components_5, Components_15, a3)
                                    and floatEquals(Components_6, Components_16, a3)
                                        and floatEquals(Components_7, Components_17, a3)
                                            and floatEquals(Components_8, Components_18, a3)
                                                and floatEquals(Components_9, Components_19, a3)
                                                    and floatEquals(Components_10, Components_20, a3)
    end,
    getRotationString = function(a1) -- Line: 24; upvalues: valueToString (val); types: a1: userdata
        local v1 = Vector3.new((a1:ToOrientation()))
        return valueToString((Vector3.new(math.deg(v1.X), math.deg(v1.Y), (math.deg(v1.Z)))))
    end,
}