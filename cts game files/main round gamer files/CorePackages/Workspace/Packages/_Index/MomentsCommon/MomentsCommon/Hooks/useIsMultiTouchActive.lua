-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useIsMultiTouchActive
-- Decompile time: 2.18 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")
local useEffect = React.useEffect
local useState = React.useState

return function(a1)
    -- Line: 27
    -- upvalues: useState (val), useEffect (val), UserInputService (val)
    -- types: a1: boolean
    local v1, u4 = useState(false)
    local v2 = {a1}

    useEffect(
        function() -- Line: 30; upvalues: a1 (val), u4 (val), UserInputService (upval)
            if not a1 then
                u4(false)
                return nil
            end

            local u5 = {}

            local function refreshFromActiveTouches() -- Line: 39; upvalues: u5 (val), u4 (upval)
                local v1 = 0

                for i in u5 do
                    v1 = v1 + 1
                end

                u4(v1 >= 2)
            end

            local u12 = UserInputService.TouchStarted:Connect(function(a1)
                -- Line: 47
                -- upvalues: u5 (val), u4 (upval)
                -- types: a1: userdata
                u5[a1] = true
                local v1 = 0

                for i in u5 do
                    v1 = v1 + 1
                end

                u4(v1 >= 2)
            end)
            local u18 = UserInputService.TouchEnded:Connect(function(a1)
                -- Line: 51
                -- upvalues: u5 (val), u4 (upval)
                -- types: a1: userdata
                u5[a1] = nil
                local v1 = 0

                for i in u5 do
                    v1 = v1 + 1
                end

                u4(v1 >= 2)
            end)

            return function() -- Line: 56; upvalues: u12 (val), u18 (val)
                u12:Disconnect()
                u18:Disconnect()
            end
        end,
        v2
    )

    return v1
end