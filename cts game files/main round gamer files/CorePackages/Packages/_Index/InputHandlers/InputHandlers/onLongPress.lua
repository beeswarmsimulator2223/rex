-- Script path: game:GetService("CorePackages").Packages._Index.InputHandlers.InputHandlers.onLongPress
-- Decompile time: 1.35 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.FocusNavigation)

local handleInput = require(script.Parent.handleInput)

return function(a1, a2, a3) -- Line: 7; upvalues: handleInput (val); types: a1: number
    return handleInput({hold = {durationSeconds = a1, onComplete = a2, onStep = a3}})
end