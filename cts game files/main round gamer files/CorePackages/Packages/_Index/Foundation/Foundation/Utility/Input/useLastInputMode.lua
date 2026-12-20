-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Input.useLastInputMode
-- Decompile time: 1.63 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection

require(Foundation.Utility.Input.InputMode)

local getInputMode = require(Foundation.Utility.Input.getInputMode)

local function getLastInputMode() -- Line: 16; upvalues: getInputMode (val), UserInputService (val)
    return getInputMode(UserInputService:GetLastInputType())
end

return function()
    -- Line: 20
    -- upvalues: React (val), getLastInputMode (val), useEventConnection (val), UserInputService (val)
    local v1, u4 = React.useState(getLastInputMode)
    useEventConnection(
        UserInputService.LastInputTypeChanged,
        function() -- Line: 23; upvalues: u4 (val), getLastInputMode (upval)
            u4(getLastInputMode())
        end
    )

    return v1
end