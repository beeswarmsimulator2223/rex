-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.withTextSizeOffset
-- Decompile time: 1.08 ms

local Parent = script.Parent
local Parent_3 = Parent.Parent.Parent
local Roact = require(Parent_3.Parent.Roact)
local StyleConsumer = require(Parent.StyleConsumer)

return function(a1) -- Line: 9; upvalues: Roact (val), StyleConsumer (val)
    assert(type(a1) == "function", "Expect renderCallback to be a function.")
    return Roact.createElement(
        StyleConsumer,
        {
            render = function(a1_2) -- Line: 12; upvalues: a1 (val)
                return a1(a1_2.derivedValues.textSizeOffset)
            end,
        }
    )
end