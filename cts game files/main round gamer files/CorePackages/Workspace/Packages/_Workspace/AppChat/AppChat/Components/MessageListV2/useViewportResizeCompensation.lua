-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.useViewportResizeCompensation
-- Decompile time: 4.54 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)

local function restoreDistanceFromEnd(a1, a2) -- Line: 20; types: a2: number?
    if a1 ~= nil and a2 ~= nil then
        local distanceFromEnd = a1.getScrollState().distanceFromEnd

        if (math.abs(distanceFromEnd - a2)) <= 1 then
            return
        end

        if a2 <= 1 then
            a1.scrollToEnd()
            return
        end

        a1.scrollBy(distanceFromEnd - a2)
    end
end

return function(a1, a2) -- Line: 35; upvalues: React (val); types: a1: table, a2: userdata?
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u17 = React.useRef(false)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 45; upvalues: a2 (val), u17 (val), u9 (val)
            if a2 == nil then
                return nil
            end

            local u2 = a2
            local u10 = (u2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(function()
                -- Line: 50
                -- upvalues: u17 (upval), u9 (upval), u2 (val)
                local v1 = u17
                local v2 = false

                if u9.current ~= nil then
                    v2 = u2.AbsoluteWindowSize.Y ~= u9.current
                end

                v1.current = v2
            end)

            return function() -- Line: 55; upvalues: u10 (val)
                u10:Disconnect()
            end
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 60; upvalues: u5 (val), u9 (val), u13 (val), a1 (val), u17 (val)
            return {
                onScrolled = function(a1) -- Line: 62; upvalues: u5 (upval), u9 (upval), u13 (upval); types: a1: number
                    local current = u5.current

                    if current ~= nil and current.AbsoluteWindowSize.Y == u9.current then
                        u13.current = a1
                    end
                end,
                onContentLengthChanged = function() -- Line: 70; upvalues: a1 (upval), u9 (upval), u17 (upval), u13 (upval)
                    local current = a1.current

                    if current == nil then
                        return
                    end

                    local v1 = current.getScrollState()

                    if v1.viewportLength == u9.current and not u17.current then
                        u13.current = v1.distanceFromEnd
                    end
                end,
                onViewportChanged = function(a1_2)
                    -- Line: 80
                    -- upvalues: u9 (upval), u17 (upval), a1 (upval), u13 (upval)
                    -- types: a1_2: number
                    local current = u9.current
                    u9.current = a1_2
                    u17.current = false
                    local current_2 = a1.current

                    if current ~= nil and current ~= a1_2 then
                        local current_3 = u13.current

                        if current_2 ~= nil and current_3 ~= nil then
                            local distanceFromEnd = current_2.getScrollState().distanceFromEnd

                            if not ((math.abs(distanceFromEnd - current_3)) <= 1) then
                                if not (current_3 <= 1) then
                                    current_2.scrollBy(distanceFromEnd - current_3)
                                else
                                    current_2.scrollToEnd()
                                end
                            end
                        end
                    end

                    if current_2 ~= nil then
                        u13.current = current_2.getScrollState().distanceFromEnd
                    end
                end,
                onScrollingFrameChanged = function(a1)
                    -- Line: 92
                    -- upvalues: u5 (upval), u9 (upval), u13 (upval), u17 (upval)
                    -- types: a1: userdata?
                    if u5.current ~= nil and a1 ~= u5.current then
                        u9.current = nil
                        u13.current = nil
                        u17.current = false
                    end

                    u5.current = a1
                end,
            }
        end,
        {}
    )
end