-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.useScreenHeight
-- Decompile time: 2.54 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local useScreen = require(Foundation.Providers.Overlay.useScreen)

return function() -- Line: 7; upvalues: useScreen (val), React (val)
    local u1 = useScreen()
    local v1, u11 = React.useState(u1 and u1.AbsoluteSize.Y or 0)
    local v2 = {u1}

    React.useLayoutEffect(
        function() -- Line: 11; upvalues: u1 (val), u11 (val)
            local u16 = nil

            if u1 then
                u11(u1.AbsoluteSize.Y)

                u16 = (u1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 16
                    -- upvalues: u11 (upval), u1 (upval)
                    u11(u1.AbsoluteSize.Y)
                end)
            end

            return function() -- Line: 21; upvalues: u16 (ref)
                if u16 then
                    u16:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end