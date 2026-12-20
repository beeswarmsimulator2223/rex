-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.useTextSizeOffset
-- Decompile time: 0.59 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent
local StyleContext = require(Parent_2.StyleContext)
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val), StyleContext (val)
    return React.useContext(StyleContext).derivedValues.textSizeOffset
end