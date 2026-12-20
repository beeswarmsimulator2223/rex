-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.RadioGroup.useRadioGroup
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local RadioGroupContext = require(script.Parent.RadioGroupContext)

return function() -- Line: 15; upvalues: React (val), RadioGroupContext (val)
    return React.useContext(RadioGroupContext)
end