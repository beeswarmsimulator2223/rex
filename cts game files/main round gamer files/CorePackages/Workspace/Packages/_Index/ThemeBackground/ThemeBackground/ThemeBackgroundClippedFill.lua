-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundClippedFill
-- Decompile time: 4.92 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ThemeBackgroundFill = require(Parent_2.ThemeBackgroundFill)

return function(a1) -- Line: 19; upvalues: React (val), ThemeBackgroundFill (val); types: a1: table
    local clipRight = a1.clipRight
    local overscan = a1.overscan
    local u6, u7 = React.useBinding(0)
    local u11 = React.useRef(nil)
    local v1 = {u6, clipRight}
    local u18 = React.useCallback(
        function() -- Line: 26; upvalues: u11 (val), u6 (val), clipRight (val), u7 (val)
            local current = u11.current

            if current == nil then
                return
            end

            local v1 = u6:getValue()
            local v2 = current.AbsoluteSize.X + v1
            local v3 = math.clamp(current.AbsolutePosition.X + v2 - clipRight, 0, v2)

            if v3 ~= v1 then
                u7(v3)
            end
        end,
        v1
    )
    local v2 = {u18}
    local v3 = React.useCallback(
        function(a1) -- Line: 39; upvalues: u11 (val), u18 (val); types: a1: userdata?
            u11.current = a1
            u18()
        end,
        v2
    )

    React.useLayoutEffect(
        u18,
        {u18}
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.fromOffset(-overscan, -overscan),
            Size = u6:map(function(a1) -- Line: 51; upvalues: overscan (val); types: a1: number
                return UDim2.new(1, overscan * 2 - a1, 1, overscan * 2)
            end),
            ZIndex = 0,
            ref = v3,
            [React.Change.AbsolutePosition] = u18,
            [React.Change.AbsoluteSize] = u18,
        },
        {
            ThemeBackground = React.createElement(
                ThemeBackgroundFill,
                {
                    image = a1.image,
                    baseColor = a1.baseColor,
                    onPageChanged = a1.onPageChanged,
                    Size = u6:map(function(a1) -- Line: 63; types: a1: number
                        return UDim2.new(1, a1, 1, 0)
                    end),
                }
            ),
        }
    )
end