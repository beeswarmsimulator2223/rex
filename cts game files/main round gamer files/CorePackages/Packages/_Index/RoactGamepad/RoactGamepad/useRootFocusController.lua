-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.useRootFocusController
-- Decompile time: 0.59 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local FocusController = require(script.Parent.FocusController)

return function() -- Line: 19; upvalues: React (val), FocusController (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = FocusController.createPublicApiWrapper()
    end

    return v1.current
end