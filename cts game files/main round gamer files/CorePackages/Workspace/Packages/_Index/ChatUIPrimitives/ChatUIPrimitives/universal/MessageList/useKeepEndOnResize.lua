-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.useKeepEndOnResize
-- Decompile time: 2.54 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)

local function distanceFromEnd(a1) -- Line: 9; types: a1: userdata
    return a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y
        - a1.CanvasPosition.Y
end

return function(a1, a2) -- Line: 18; upvalues: React (val); types: a1: userdata?, a2: table
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 22; upvalues: a1 (val), a2 (val)
            if a1 == nil then
                return nil
            end

            local u2 = a1
            local Y = u2.AbsoluteWindowSize.Y
            local u15 = u2.AbsoluteCanvasSize.Y - u2.AbsoluteWindowSize.Y
                - u2.CanvasPosition.Y
                <= 1
            local u16 = nil
            local u27 = (u2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 32
                -- upvalues: u2 (val), Y (ref), u16 (ref), u15 (ref)
                if u2.AbsoluteWindowSize.Y == Y and u16 == nil then
                    u15 = u2.AbsoluteCanvasSize.Y - u2.AbsoluteWindowSize.Y
                        - u2.CanvasPosition.Y
                        <= 1
                end
            end)
            local u35 = (u2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                -- Line: 39
                -- upvalues: u2 (val), Y (ref), u15 (ref), u16 (ref), a2 (upval)
                local Y_2 = u2.AbsoluteWindowSize.Y

                if Y_2 == Y then
                    return
                end

                Y = Y_2

                if u15 and u16 == nil then
                    u16 = task.defer(function() -- Line: 48; upvalues: u16 (upval), a2 (upval)
                        u16 = nil
                        local current = a2.current

                        if current ~= nil then
                            current.scrollToEnd()
                        end
                    end)
                end
            end)

            return function() -- Line: 56; upvalues: u27 (val), u35 (val), u16 (ref)
                u27:Disconnect()
                u35:Disconnect()

                if u16 ~= nil then
                    task.cancel(u16)
                end
            end
        end,
        v1
    )
end