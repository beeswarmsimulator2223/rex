-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.useScreenSize
-- Decompile time: 1.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useScreen = require(Foundation.Providers.Overlay.useScreen)

return function() -- Line: 7; upvalues: useScreen (val), React (val)
    local u1 = useScreen()
    local v1, u13 = React.useState(u1 and u1.AbsoluteSize or Vector2.new(0, 0))
    local v2 = {u1}

    React.useLayoutEffect(
        function() -- Line: 11; upvalues: u1 (val), u13 (val)
            local u15 = nil

            if u1 then
                u13(u1.AbsoluteSize)

                u15 = (u1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 16
                    -- upvalues: u13 (upval), u1 (upval)
                    u13(u1.AbsoluteSize)
                end)
            end

            return function() -- Line: 21; upvalues: u15 (ref)
                if u15 then
                    u15:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end