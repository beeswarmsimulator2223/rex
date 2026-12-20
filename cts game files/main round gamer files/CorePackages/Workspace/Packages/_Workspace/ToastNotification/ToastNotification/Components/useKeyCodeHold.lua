-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.useKeyCodeHold
-- Decompile time: 4.63 ms

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("ToastNotification")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4, a5)
    -- Line: 14
    -- upvalues: React (val), UserInputService (val), RunService (val)
    -- types: a2: number, a3: number, a4: function, a5: boolean?
    local u8, u9 = React.useState(false)
    local v1, u14 = React.useBinding(0)
    local u18 = React.useRef(nil)
    local v2 = {a5, a1}

    React.useEffect(
        function() -- Line: 25; upvalues: a5 (val), UserInputService (upval), a1 (val), u9 (val)
            if a5 then
                return
            end

            local u6 = UserInputService.InputBegan:Connect(function(a1_2, a2)
                -- Line: 30
                -- upvalues: a1 (upval), u9 (upval)
                if a2 then
                    return
                end

                if a1_2.KeyCode == a1 then
                    u9(true)
                end
            end)
            local u12 = UserInputService.InputEnded:Connect(function(a1_2)
                -- Line: 40
                -- upvalues: a1 (upval), u9 (upval)
                if a1_2.KeyCode == a1 then
                    u9(false)
                end
            end)

            return function() -- Line: 46; upvalues: u6 (val), u12 (val), u9 (upval)
                u6:Disconnect()
                u12:Disconnect()
                u9(false)
            end
        end,
        v2
    )

    v2 = {u8, a4, a2, a3}
    React.useEffect(
        function()
            -- Line: 53
            -- upvalues: u8 (val), u18 (val), RunService (upval), a2 (val), a3 (val), a4 (val), u14 (val)
            if not u8 then
                return
            end

            local function disconnect() -- Line: 58; upvalues: u18 (upval)
                if u18.current then
                    u18.current:Disconnect()

                    u18.current = nil
                end
            end

            local u2 = 0
            u18.current = RunService.Heartbeat:Connect(function(a1)
                -- Line: 66
                -- upvalues: u2 (ref), a2 (upval), a3 (upval), u18 (upval), a4 (upval), u14 (upval)
                u2 = u2 + a1

                if u2 < a2 then
                    return
                end

                if a3 == 0 then
                    if u18.current then
                        u18.current:Disconnect()

                        u18.current = nil
                    end

                    a4()

                    return
                end

                local v1 = math.clamp((u2 - a2) / a3, 0, 1)
                u14(v1)

                if v1 >= 1 then
                    if u18.current then
                        u18.current:Disconnect()

                        u18.current = nil
                    end

                    a4()
                end
            end)

            return function() -- Line: 89; upvalues: u18 (upval), u14 (upval)
                if u18.current then
                    u18.current:Disconnect()

                    u18.current = nil
                end

                u14(0)
            end
        end,
        v2
    )

    return {holding = u8, holdProgress = v1}
end