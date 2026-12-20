-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundLayer
-- Decompile time: 4.06 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local GetThemeBackgroundStore = require(Parent_2.Stores.GetThemeBackgroundStore)
local ThemeBackgroundFill = require(Parent_2.ThemeBackgroundFill)
local ThemeBackgroundClippedFill = require(Parent_2.ThemeBackgroundClippedFill)

return function(a1)
    -- Line: 25
    -- upvalues: GetThemeBackgroundStore (val), React (val), ThemeBackgroundClippedFill (val), ThemeBackgroundFill (val)
    -- types: a1: table
    local u3 = GetThemeBackgroundStore(false)
    local image = a1.image
    local baseColor = a1.baseColor
    local v1 = {u3, image, baseColor}

    React.useLayoutEffect(
        function() -- Line: 30; upvalues: u3 (val), image (val), baseColor (val)
            local v1 = if not image then nil else {image = image, baseColor = baseColor}
            u3.setThemeBackground(v1)

            return function() -- Line: 32; upvalues: u3 (upval)
                u3.setThemeBackground(nil)
            end
        end,
        v1
    )

    v1 = {u3}
    local v2 = React.useCallback(
        function(a1) -- Line: 37; upvalues: u3 (val); types: a1: userdata?
            if a1 then
                u3.setGeometry({position = a1.AbsolutePosition, size = a1.AbsoluteSize})
            end
        end,
        v1
    )
    local v3 = a1.overscan or 0
    local clipRight = a1.clipRight
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v4 = {
        ThemeBackgroundClip = if not image or clipRight == nil then
            nil
        else
            React.createElement(
                ThemeBackgroundClippedFill,
                {
                    image = image,
                    baseColor = baseColor,
                    onPageChanged = v2,
                    overscan = v3,
                    clipRight = clipRight,
                }
            ),
    }
    v4.ThemeBackground = if not image or clipRight ~= nil then
        nil
    else
        React.createElement(
            ThemeBackgroundFill,
            {
                image = image,
                baseColor = baseColor,
                onPageChanged = v2,
                Position = UDim2.fromOffset(-v3, -v3),
                Size = UDim2.new(1, v3 * 2, 1, v3 * 2),
            }
        )
    v4.Content = React.createElement(React.Fragment, nil, a1.children)

    return createElement(Fragment, nil, v4)
end