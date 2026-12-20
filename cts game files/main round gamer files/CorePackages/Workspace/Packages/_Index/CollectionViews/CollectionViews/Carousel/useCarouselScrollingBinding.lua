-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.useCarouselScrollingBinding
-- Decompile time: 1.99 ms

local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 9; upvalues: React (val), RunService (val); types: a1: table, a2: boolean
    local v1, u6 = React.useBinding(false)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 15; upvalues: a1 (val), a2 (val), u6 (val), RunService (upval)
            local current = a1.current

            if a2 and current then
                assert(current, "scrollingFrame must exist")

                local u7 = 0
                local u8 = nil
                local u16 = (current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 25
                    -- upvalues: u7 (ref), u8 (ref), u6 (upval), RunService (upval)
                    u7 = os.clock() + 0.01

                    if not u8 then
                        u6(true)

                        u8 = RunService.Heartbeat:Connect(function()
                            -- Line: 29
                            -- upvalues: u7 (upval), u6 (upval), u8 (upval)
                            local v1 = os.clock()

                            if u7 <= v1 then
                                u6(false)

                                if u8 then
                                    u8:Disconnect()

                                    u8 = nil
                                end
                            end
                        end)
                    end
                end)

                return function() -- Line: 41; upvalues: u16 (val), u8 (ref)
                    u16:Disconnect()

                    if u8 then
                        u8:Disconnect()
                    end
                end
            end

            return nil
        end,
        v2
    )

    return v1
end