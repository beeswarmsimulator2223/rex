-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.useSectionHeaderLayout
-- Decompile time: 3.12 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 17
    -- upvalues: useTokens (val), React (val)
    -- types: a3: boolean, a4: number?, a5: boolean?, a6: boolean?
    local u7 = useTokens()
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 28; upvalues: a1 (val)
            if a1 == nil then
                return nil
            end

            return a1:map(function(a1) -- Line: 32; types: a1: number
                return 1 - a1
            end)
        end,
        v1
    )
    local v3 = {a1, a2, a3, a4, u7}
    local v4 = React.useMemo(
        function() -- Line: 39; upvalues: a1 (val), a2 (val), u7 (val), a3 (val), a4 (val)
            if a1 ~= nil and a2 ~= nil then
                local Size_1000 = u7.Size.Size_1000
                return a1:map(function(a1)
                    -- Line: 44
                    -- upvalues: Size_1000 (val), a3 (upval), a4 (upval)
                    -- types: a1: number
                    local v1 = Size_1000 * (1 - a1)

                    if a3 and a4 ~= nil then
                        return UDim2.fromOffset(a4, v1)
                    end

                    return UDim2.new(1, 0, 0, v1)
                end)
            end

            return nil
        end,
        v3
    )
    local u25 = if a5 ~= nil then a5 else true
    local v5 = {a1, u25, a2, u7}
    local v6 = {a6, a1, u7}

    return {
        dividerRevealSize = React.useMemo(
            function() -- Line: 54; upvalues: a1 (val), a2 (val), u25 (val), u7 (val)
                if a1 ~= nil and a2 ~= nil then
                    local Standard = if not u25 then
                        u7.Stroke.Standard
                    else
                        u7.Size.Size_200 * 2 + u7.Stroke.Standard
                    return a1:map(function(a1) -- Line: 61; upvalues: Standard (val); types: a1: number
                        return UDim2.new(1, 0, 0, Standard * a1)
                    end)
                end

                return nil
            end,
            v5
        ),
        incomingTransparency = v2,
        sectionPadding = React.useMemo(
            function() -- Line: 68; upvalues: a1 (val), a6 (val), u7 (val)
                if a1 == nil then
                    return nil
                end

                local Small = if a6 ~= true then u7.Padding.XXSmall else u7.Padding.Small
                local Small_2 = if a6 ~= true then u7.Padding.Small else 0

                return {
                    bottom = a1:map(function(a1) -- Line: 74; upvalues: Small (val), Small_2 (val); types: a1: number
                        return UDim.new(0, (math.lerp(Small, Small_2, a1)))
                    end),
                }
            end,
            v6
        ),
        titleMinHeight = u7.Size.Size_1000,
        titleSize = v4,
    }
end