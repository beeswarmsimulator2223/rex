-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.usePreferredInput
-- Decompile time: 1.10 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local UserInputService = (require(Foundation.Utility.Wrappers.Services)).UserInputService

return function() -- Line: 7; upvalues: React (val), UserInputService (val)
    local v1, u5 = React.useState(UserInputService.PreferredInput)
    React.useEffect(
        function() -- Line: 10; upvalues: UserInputService (upval), u5 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
                -- Line: 12
                -- upvalues: u5 (upval), UserInputService (upval)
                u5(UserInputService.PreferredInput)
            end)
            u5(UserInputService.PreferredInput)

            return function() -- Line: 18; upvalues: u8 (val)
                if u8 then
                    u8:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end