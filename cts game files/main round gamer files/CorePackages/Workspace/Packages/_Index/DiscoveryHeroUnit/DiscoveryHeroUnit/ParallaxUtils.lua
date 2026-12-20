-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryHeroUnit.DiscoveryHeroUnit.ParallaxUtils
-- Decompile time: 5.42 ms

local Parent = (script:FindFirstAncestor("DiscoveryHeroUnit")).Parent
local React = require(Parent.React)

local function customEasing(a1, a2, a3, a4, a5) -- Line: 99
    return (1 - a1) ^ 3 * a2 + 3 * (1 - a1) ^ 2 * a1 * a3
        + 3 * (1 - a1) * a1 ^ 2 * a4
        + a1 ^ 3 * a5
end

return {
    useNormalizedVerticalProgress = function(a1, a2) -- Line: 31; upvalues: React (val); types: a1: table, a2: table
        local v1, u6 = React.useBinding(-1)
        local v2 = {a2, a1}

        React.useEffect(
            function() -- Line: 38; upvalues: a1 (val), a2 (val), u6 (val)
                local u76 = {}

                if a1 and a1.current and a2.current then
                    local current = a2.current
                    local current_2 = a1.current
                    local Y = current_2.AbsolutePosition.Y
                    local Y_2 = current_2.AbsoluteWindowSize.Y

                    local function calculateOffset() -- Line: 48; upvalues: current (val), current_2 (val), Y (ref)
                        return current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y
                    end

                    local u20 = current.AbsolutePosition.Y + current_2.CanvasPosition.Y
                        - Y

                    local function updateWindowParams()
                        -- Line: 66
                        -- upvalues: Y (ref), current_2 (val), Y_2 (ref), u20 (ref), current (val), u6 (upval)
                        Y = current_2.AbsolutePosition.Y
                        Y_2 = current_2.AbsoluteWindowSize.Y
                        u20 = current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y

                        if Y_2 == 0 then
                            return
                        end

                        local v1 = (u20 - current_2.CanvasPosition.Y) / Y_2
                        u6(v1)
                    end

                    Y = current_2.AbsolutePosition.Y
                    Y_2 = current_2.AbsoluteWindowSize.Y
                    u20 = current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y

                    if Y_2 ~= 0 then
                        local Y_5 = current_2.CanvasPosition.Y
                        local v1 = (u20 - Y_5) / Y_2

                        u6(v1)
                    end

                    u76 = {
                        (current_2:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateWindowParams),
                        (current_2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(updateWindowParams),
                        (current_2:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(updateWindowParams),
                        ((current_2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                            -- Line: 55
                            -- upvalues: Y_2 (ref), u20 (ref), current_2 (val), u6 (upval)
                            if Y_2 == 0 then
                                return
                            end

                            local v1 = (u20 - current_2.CanvasPosition.Y) / Y_2
                            u6(v1)
                        end)),
                    }
                end

                return function() -- Line: 82; upvalues: u76 (ref)
                    for i, j in u76 do
                        j:Disconnect()
                    end
                end
            end,
            v2
        )

        return v1
    end,
    getYPositionOffsetForMotion = function(a1, a2, a3, a4) -- Line: 103; types: a1: number, a2: number, a3: number, a4: number
        local v1
        local v2 = math.clamp(a1, -1, 1)

        if v2 >= 0 then
            v1 = (1 - v2) ^ 3 * 0 + 3 * (1 - v2) ^ 2 * v2 * 0.3
                + 3 * (1 - v2) * v2 ^ 2 * 0.6
                + v2 ^ 3 * 1
            return a3 * v1 + a4 * (1 - v1)
        end

        local v3 = -v2
        v1 = (1 - v3) ^ 3 * 0 + 3 * (1 - v3) ^ 2 * v3 * 0.3
            + 3 * (1 - v3) * v3 ^ 2 * 0.6
            + v3 ^ 3 * 1

        return a2 * v1 + a4 * (1 - v1)
    end,
    getNormalizedTopPosition = function(a1, a2) -- Line: 8; types: a1: userdata?, a2: userdata?
        if a2 and a1 then
            local Y = a1.AbsolutePosition.Y
            local Y_2 = a1.AbsoluteWindowSize.Y
            local v1 = a2.AbsolutePosition.Y + a1.CanvasPosition.Y - Y
                - a1.CanvasPosition.Y

            if Y_2 == 0 then
                return nil
            end

            return v1 / Y_2
        end

        return nil
    end,
}