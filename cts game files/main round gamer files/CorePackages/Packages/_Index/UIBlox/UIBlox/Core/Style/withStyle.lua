-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.withStyle
-- Decompile time: 0.75 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent.Parent
local Roact = require(Parent_2.Parent.Roact)
local StyleConsumer = require(Parent.StyleConsumer)

require(Parent_2.App.Style.StyleTypes)

return function(a1) -- Line: 9; upvalues: Roact (val), StyleConsumer (val); types: a1: function
    assert(type(a1) == "function", "Expect renderCallback to be a function.")
    return Roact.createElement(
        StyleConsumer,
        {
            render = function(a1_2) -- Line: 12; upvalues: a1 (val)
                return a1(a1_2.style)
            end,
        }
    )
end