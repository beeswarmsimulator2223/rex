-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.createLazyComponent
-- Decompile time: 0.55 ms

local Parent = script.Parent.Parent.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

return function(a1) -- Line: 15; upvalues: React (val), Cryo (val); types: a1: function
    return React.forwardRef(function(a1_2, a2) -- Line: 18; upvalues: React (upval), a1 (val), Cryo (upval)
        return React.createElement(
            a1(),
            Cryo.Dictionary.join(
                a1_2,
                {ref = a2}
            )
        )
    end)
end