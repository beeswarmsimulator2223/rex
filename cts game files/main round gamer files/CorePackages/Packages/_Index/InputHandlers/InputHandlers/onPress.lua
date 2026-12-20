-- Script path: game:GetService("CorePackages").Packages._Index.InputHandlers.InputHandlers.onPress
-- Decompile time: 0.38 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.FocusNavigation)

local handleInput = require(script.Parent.handleInput)

return function(a1) -- Line: 7; upvalues: handleInput (val)
    return handleInput({onPress = a1})
end