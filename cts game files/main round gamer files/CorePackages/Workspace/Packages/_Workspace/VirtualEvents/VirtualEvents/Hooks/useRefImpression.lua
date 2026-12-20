-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Hooks.useRefImpression
-- Decompile time: 3.81 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)

return function(a1, a2) -- Line: 5; upvalues: React (val); types: a1: table, a2: function
    local u5 = React.useRef(false)
    local v1 = {a2}
    local u11 = React.useCallback(
        function(a1, a2_2) -- Line: 8; upvalues: u5 (val), a2 (val); types: a1: userdata, a2_2: userdata
            if a1.AbsolutePosition.Y <= a2_2.AbsoluteSize.Y then
                u5.current = true
                a2()
            end
        end,
        v1
    )

    React.useEffect(function() -- Line: 15; upvalues: u5 (val), a1 (val), u11 (val)
        if u5.current then
            return
        end

        local current = a1.current
        local u21 = nil

        if current then
            local u8 = current:FindFirstAncestorWhichIsA("ScreenGui")

            if u8 then
                u11(current, u8)

                u21 = (current:GetPropertyChangedSignal("AbsolutePosition")):Connect(function()
                    -- Line: 29
                    -- upvalues: u5 (upval), u11 (upval), current (val), u8 (val)
                    if u5.current then
                        return
                    end

                    u11(current, u8)
                end)
            end
        end

        return function() -- Line: 39; upvalues: u21 (ref)
            if u21 then
                u21:Disconnect()
            end
        end
    end)
end