-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useInputPlatform.useInputPlatform
-- Decompile time: 1.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers.Services).UserInputService

require(Foundation.Enums.InputPlatform)

local detectInputPlatform = require(script.Parent.detectInputPlatform)

return function() -- Line: 24; upvalues: React (val), detectInputPlatform (val), UserInputService (val)
    local v1, u4 = React.useState(detectInputPlatform)
    React.useEffect(
        function() -- Line: 27; upvalues: u4 (val), detectInputPlatform (upval), UserInputService (upval)
            local function refresh() -- Line: 28; upvalues: u4 (upval), detectInputPlatform (upval)
                u4(detectInputPlatform())
            end

            local u6 = UserInputService.GamepadConnected:Connect(refresh)
            local u12 = UserInputService.GamepadDisconnected:Connect(refresh)

            u4(detectInputPlatform())

            return function() -- Line: 37; upvalues: u6 (val), u12 (val)
                u6:Disconnect()
                u12:Disconnect()
            end
        end,
        {}
    )

    return v1
end