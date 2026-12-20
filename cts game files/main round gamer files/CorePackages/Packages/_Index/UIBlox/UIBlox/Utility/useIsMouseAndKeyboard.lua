-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.useIsMouseAndKeyboard
-- Decompile time: 0.47 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local InputType = require(Parent.Enums.InputType)
local useInputType = require(Parent_2.useInputType)

return function() -- Line: 11; upvalues: useInputType (val), InputType (val)
    return useInputType() == InputType.MouseAndKeyboard
end