-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.DateTimePicker.Calendar.useScrollToSelectedRef
-- Decompile time: 2.39 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Dropdown)

return function(a1, a2) -- Line: 13; upvalues: React (val); types: a1: table, a2: number
    local u5 = React.useRef(nil)
    local u10 = React.useCallback(
        function() -- Line: 15; upvalues: u5 (val)
            if u5.current then
                for i, j in u5.current do
                    j:Disconnect()
                end

                u5.current = nil
            end
        end,
        {}
    )
    local v1 = {a1, a2, u10}
    local v2 = React.useCallback(
        function(a1_2) -- Line: 24; upvalues: u10 (val), a1 (val), a2 (val), u5 (val); types: a1_2: userdata?
            u10()

            if not a1_2 then
                return
            end

            local function scrollToSelected() -- Line: 31; upvalues: a1 (upval), a1_2 (val), a2 (upval)
                local v1 = #a1
                local Y = a1_2.AbsoluteCanvasSize.Y
                local Y_2 = a1_2.AbsoluteWindowSize.Y

                if v1 ~= 0 and not (Y_2 <= 0) and not (Y <= Y_2) then
                    local v2 = Y / v1
                    local v3 = 0

                    for i, j in a1 do
                        if j.id == a2 then
                            v3 = i - 1
                            break
                        end
                    end

                    a1_2.CanvasPosition = Vector2.new(0, (math.clamp(v3 * v2 - Y_2 / 2 + v2 / 2, 0, Y - Y_2)))

                    return true
                end

                return false
            end

            if not scrollToSelected() then
                local function onSizeChanged() -- Line: 52; upvalues: scrollToSelected (val), u10 (upval)
                    if scrollToSelected() then
                        u10()
                    end
                end

                u5.current = {
                    (a1_2:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(onSizeChanged),
                    ((a1_2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(onSizeChanged)),
                }
            end
        end,
        v1
    )
    local v3 = {u10}

    React.useEffect(
        function() -- Line: 64; upvalues: u10 (val)
            return u10
        end,
        v3
    )

    return v2
end