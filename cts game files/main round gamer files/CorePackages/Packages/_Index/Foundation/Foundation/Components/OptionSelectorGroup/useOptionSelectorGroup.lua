-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OptionSelectorGroup.useOptionSelectorGroup
-- Decompile time: 0.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.Orientation)

local OptionSelectorGroupContext = require(script.Parent.OptionSelectorGroupContext)

return function() -- Line: 11; upvalues: React (val), OptionSelectorGroupContext (val)
    return React.useContext(OptionSelectorGroupContext)
end