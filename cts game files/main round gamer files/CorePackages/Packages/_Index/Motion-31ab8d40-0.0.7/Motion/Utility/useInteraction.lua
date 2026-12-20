-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion.Utility.useInteraction
-- Decompile time: 1.80 ms

local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)

return function(a1) -- Line: 11; upvalues: React (val); types: a1: function
    local u4, u5 = React.useState(false)
    local u9, u10 = React.useState(false)

    return {
        onInputBegan = function(a1, a2) -- Line: 16; upvalues: u5 (val)
            if a2.UserInputType == Enum.UserInputType.MouseButton1 then
                u5(true)
            end
        end,
        onInputEnded = function(a1_2, a2) -- Line: 22; upvalues: u4 (val), u9 (val), a1 (val), u5 (val)
            if a2.UserInputType == Enum.UserInputType.MouseButton1 then
                if u4 and u9 then
                    a1()
                end

                u5(false)
            end
        end,
        onMouseEnter = function() -- Line: 31; upvalues: u10 (val)
            u10(true)
        end,
        onMouseLeave = function() -- Line: 35; upvalues: u10 (val), u5 (val)
            u10(false)
            u5(false)
        end,
    }, u4, u9
end