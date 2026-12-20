-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.components.SwipeDetectionWrapper
-- Decompile time: 9.91 ms

local UserInputService = game:GetService("UserInputService")
local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)

return function(a1) -- Line: 19; upvalues: React (val), UserInputService (val); types: a1: table
    local u3 = React.createRef()
    local u7, u8 = React.useState(false)
    local useEffect = React.useEffect
    local v1 = {a1.swipeEnabled, a1.swipeCallback, u3, u7}

    useEffect(
        function() -- Line: 23; upvalues: a1 (val), UserInputService (upval), u3 (val), u8 (val), u7 (val)
            if a1.swipeEnabled and a1.swipeCallback then
                local u9 = UserInputService.TouchStarted:Connect(function(a1)
                    -- Line: 29
                    -- upvalues: u3 (upval), u8 (upval)
                    local current = u3 and u3.current

                    if not current then
                        return
                    end

                    local v1 = (Vector2.new(a1.Position.X, a1.Position.Y))
                        - current.AbsolutePosition

                    if 0 <= v1.X
                        and 0 <= v1.Y
                        and v1.X <= current.AbsoluteSize.X
                        and v1.Y <= current.AbsoluteSize.Y then
                        u8(true)
                    end
                end)
                local u15 = UserInputService.TouchEnded:Connect(function() -- Line: 46; upvalues: u8 (upval)
                    u8(false)
                end)
                local u23 = if not u7 then
                    nil
                else
                    UserInputService.TouchSwipe:Connect(function(a1_2) -- Line: 50; upvalues: u7 (upval), a1 (upval)
                        if u7 then
                            a1.swipeCallback(a1_2)
                        end
                    end)

                return function() -- Line: 57; upvalues: u9 (val), u15 (val), u23 (val)
                    u9:Disconnect()
                    u15:Disconnect()

                    if u23 then
                        u23:Disconnect()
                    end
                end
            end

            u8(false)

            return nil
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Active = true,
            Size = a1.Size,
            AutomaticSize = a1.AutomaticSize,
            ref = u3,
        },
        a1.children
    )
end