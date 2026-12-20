-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.useHorizontalScrolledToEndThreshold
-- Decompile time: 3.43 ms

local Parent = (script:FindFirstAncestor("CollectionViews")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4)
    -- Line: 5
    -- upvalues: React (val)
    -- types: a1: table, a2: number?, a3: function?, a4: boolean
    local u7 = React.useRef(false)
    local v1 = {a1, a4, a2, a3}

    React.useEffect(
        function() -- Line: 20; upvalues: a4 (val), a1 (val), a3 (val), a2 (val), u7 (val)
            if not a4 then
                return nil
            end

            local u2 = {}
            local v1 = false

            if a1.current ~= nil then
                v1 = false

                if a3 ~= nil then
                    v1 = a2 ~= nil
                end
            end

            if v1 then
                local current = a1.current

                local function checkThreshold()
                    -- Line: 32
                    -- upvalues: current (val), a2 (upval), u7 (upval), a3 (upval)
                    local v1 = current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X
                        - a2
                    local X = current.CanvasPosition.X

                    if X < v1 and u7.current then
                        u7.current = false
                        return
                    end

                    if v1 < X and not u7.current then
                        u7.current = true
                        a3()
                    end
                end

                table.insert(
                    u2,
                    ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                        -- Line: 46
                        -- upvalues: current (val), a2 (upval), u7 (upval), a3 (upval)
                        local v1 = current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X
                            - a2
                        local X = current.CanvasPosition.X

                        if X < v1 and u7.current then
                            u7.current = false
                            return
                        end

                        if v1 < X and not u7.current then
                            u7.current = true
                            a3()
                        end
                    end))
                )

                table.insert(
                    u2,
                    ((current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                        -- Line: 53
                        -- upvalues: current (val), a2 (upval), u7 (upval), a3 (upval)
                        local v1 = current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X
                            - a2
                        local X = current.CanvasPosition.X

                        if X < v1 and u7.current then
                            u7.current = false
                            return
                        end

                        if v1 < X and not u7.current then
                            u7.current = true
                            a3()
                        end
                    end))
                )

                table.insert(
                    u2,
                    ((current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                        -- Line: 59
                        -- upvalues: current (val), a2 (upval), u7 (upval), a3 (upval)
                        local v1 = current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X
                            - a2
                        local X = current.CanvasPosition.X

                        if X < v1 and u7.current then
                            u7.current = false
                            return
                        end

                        if v1 < X and not u7.current then
                            u7.current = true
                            a3()
                        end
                    end))
                )

                local v2 = current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X
                    - a2
                local X = current.CanvasPosition.X

                if not (X < v2) then
                    if v2 < X and not u7.current then
                        u7.current = true
                        a3()
                    end
                elseif u7.current then
                    u7.current = false
                elseif v2 < X and not u7.current then
                    u7.current = true
                    a3()
                end
            end

            return function() -- Line: 65; upvalues: u2 (val)
                for i, j in u2 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end