-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useVerticalScrolledToEndThreshold
-- Decompile time: 6.89 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
local React = require(Parent.React)
local u14 = game:DefineFastFlag("SduiFeedCacheScrollExtents", false)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: React (val), u14 (val)
    -- types: a1: table, a2: number?, a3: function?
    local u6 = React.useRef(false)
    local u10 = React.useRef(a3)
    u10.current = a3

    if a3 == nil then
        a2 = nil
    end

    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 26; upvalues: a2 (ref), a1 (val), u14 (upval), u6 (val), u10 (val)
            if a2 ~= nil and a1.current ~= nil then
                local u83
                local u3 = {}
                local current = a1.current

                if not u14 then
                    local function checkThreshold()
                        -- Line: 85
                        -- upvalues: current (val), a2 (upval), u6 (upval), u10 (upval)
                        local v1 = current.AbsoluteCanvasSize.Y - current.AbsoluteWindowSize.Y
                            - a2
                        local Y = current.CanvasPosition.Y

                        if Y < v1 and u6.current then
                            u6.current = false
                            return
                        end

                        if v1 < Y and not u6.current then
                            u6.current = true

                            if u10.current then
                                u10.current()
                            end
                        end
                    end

                    table.insert(u3, ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(checkThreshold)))
                    table.insert(u3, ((current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(checkThreshold)))
                    table.insert(u3, ((current:GetPropertyChangedSignal("CanvasPosition")):Connect(checkThreshold)))

                    u83 = checkThreshold
                else
                    local Y = current.AbsoluteCanvasSize.Y
                    local Y_2 = current.AbsoluteWindowSize.Y

                    local function refreshSizes() -- Line: 45; upvalues: Y (ref), current (val), Y_2 (ref)
                        Y = current.AbsoluteCanvasSize.Y
                        Y_2 = current.AbsoluteWindowSize.Y
                    end

                    local function refreshSizesAndEvaluate()
                        -- Line: 65
                        -- upvalues: Y (ref), current (val), Y_2 (ref), a2 (upval), u6 (upval), u10 (upval)
                        Y = current.AbsoluteCanvasSize.Y
                        Y_2 = current.AbsoluteWindowSize.Y
                        local v1 = Y - Y_2 - a2
                        local Y_3 = current.CanvasPosition.Y

                        if Y_3 < v1 and u6.current then
                            u6.current = false
                            return
                        end

                        if v1 < Y_3 and not u6.current then
                            u6.current = true

                            if u10.current then
                                u10.current()
                            end
                        end
                    end

                    table.insert(u3, ((current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(refreshSizesAndEvaluate)))
                    table.insert(u3, ((current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(refreshSizesAndEvaluate)))

                    table.insert(
                        u3,
                        ((current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                            -- Line: 51
                            -- upvalues: Y (ref), Y_2 (ref), a2 (upval), current (val), u6 (upval), u10 (upval)
                            local v1 = Y - Y_2 - a2
                            local Y_3 = current.CanvasPosition.Y

                            if Y_3 < v1 and u6.current then
                                u6.current = false
                                return
                            end

                            if v1 < Y_3 and not u6.current then
                                u6.current = true

                                if u10.current then
                                    u10.current()
                                end
                            end
                        end))
                    )

                    u83 = refreshSizesAndEvaluate
                end

                local u84 = false
                task.defer(function() -- Line: 117; upvalues: u84 (ref), u83 (ref)
                    if not u84 then
                        u83()
                    end
                end)

                return function() -- Line: 123; upvalues: u84 (ref), u3 (val)
                    u84 = true

                    for i, j in u3 do
                        j:Disconnect()
                    end
                end
            end

            return nil
        end,
        v1
    )
end