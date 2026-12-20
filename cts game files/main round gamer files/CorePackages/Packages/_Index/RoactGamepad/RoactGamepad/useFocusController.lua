-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.useFocusController
-- Decompile time: 0.74 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local FocusContext = require(script.Parent.FocusContext)

return function() -- Line: 10; upvalues: React (val), FocusContext (val)
    local v1 = React.useContext(FocusContext)

    if v1 then
        return v1.focusNode.focusController
    end

    return nil
end