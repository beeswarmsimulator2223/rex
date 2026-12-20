-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Hooks.usePeopleWindowWidth
-- Decompile time: 1.84 ms

local Parent = (script:FindFirstAncestor("PeopleReactView")).Parent
local React = require(Parent.React)

return function() -- Line: 8; upvalues: React (val)
    local v1, u4 = React.useState(0)
    local u8 = React.useRef(nil)

    return v1,
        (React.useCallback(
            function(a1) -- Line: 12; upvalues: u8 (val), u4 (val); types: a1: userdata?
                if u8.current then
                    u8.current()

                    u8.current = nil
                end

                if not a1 then
                    return
                end

                local u9 = nil

                local function track() -- Line: 22; upvalues: u9 (ref), a1 (val), u4 (upval)
                    if u9 then
                        u9:Disconnect()
                    end

                    local u10 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")

                    if not u10 then
                        u10 = a1
                    end

                    u4(u10.AbsoluteSize.X)

                    u9 = (u10:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 28
                        -- upvalues: u4 (upval), u10 (val)
                        u4(u10.AbsoluteSize.X)
                    end)
                end

                track()

                local u17 = a1.AncestryChanged:Connect(track)

                function u8.current() -- Line: 37; upvalues: u17 (val), u9 (ref)
                    u17:Disconnect()

                    if u9 then
                        u9:Disconnect()
                    end
                end
            end,
            {}
        ))
end