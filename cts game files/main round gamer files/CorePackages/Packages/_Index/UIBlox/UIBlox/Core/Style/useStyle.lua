-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.useStyle
-- Decompile time: 0.47 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent.Parent
local Parent = Parent_3.Parent

require(Parent_3.App.Style.StyleTypes)

local StyleContext = require(Parent_2.StyleContext)
local React = require(Parent.React)

return function() -- Line: 15; upvalues: React (val), StyleContext (val)
    return React.useContext(StyleContext).style
end