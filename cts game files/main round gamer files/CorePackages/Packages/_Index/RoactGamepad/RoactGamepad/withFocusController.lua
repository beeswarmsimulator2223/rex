-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.withFocusController
-- Decompile time: 1.73 ms

local Parent_2 = script.Parent.Parent
local Roact = require(Parent_2.Roact)
local FocusContext = require(script.Parent.FocusContext)

local function FocusControllerConsumer(a1) -- Line: 9; upvalues: Roact (val), FocusContext (val)
    return Roact.createElement(
        FocusContext.Consumer,
        {
            render = function(a1_2) -- Line: 11; upvalues: a1 (val)
                return a1.render(if not a1_2 then nil else a1_2.focusNode.focusController)
            end,
        }
    )
end

return function(a1) -- Line: 24; upvalues: Roact (val), FocusControllerConsumer (val)
    return Roact.createElement(
        FocusControllerConsumer,
        {render = a1}
    )
end