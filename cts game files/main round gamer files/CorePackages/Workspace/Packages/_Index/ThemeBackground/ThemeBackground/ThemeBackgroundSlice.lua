-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundSlice
-- Decompile time: 3.57 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetThemeBackgroundStore = require(Parent_2.Stores.GetThemeBackgroundStore)
local ThemeBackgroundImage = require(Parent_2.ThemeBackgroundImage)

require(Parent_2.ThemeBackgroundTypes)

return function(a1)
    -- Line: 18
    -- upvalues: SignalsReact (val), GetThemeBackgroundStore (val), React (val), ThemeBackgroundImage (val)
    -- types: a1: table
    local u7 = SignalsReact.useSignalBinding(GetThemeBackgroundStore(false).getGeometry)
    local u11, u12 = React.useBinding(Vector2.zero)
    local v1 = React.useCallback(
        function(a1) -- Line: 21; upvalues: u12 (val); types: a1: userdata?
            if a1 then
                u12(a1.AbsolutePosition)
            end
        end,
        {}
    )

    return React.createElement(
        "Frame",
        {
            BackgroundColor3 = a1.baseColor,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1),
            ZIndex = -1,
            ref = v1,
            [React.Change.AbsolutePosition] = v1,
        },
        {
            Image = React.createElement(
                ThemeBackgroundImage,
                {
                    image = a1.image,
                    Position = React.useMemo(
                        function() -- Line: 27; upvalues: React (upval), u7 (val), u11 (val)
                            return React.joinBindings({u7, u11}):map(function(a1) -- Line: 28
                                local v1 = a1[1].position - a1[2]
                                return UDim2.fromOffset(v1.X, v1.Y)
                            end)
                        end,
                        {u7}
                    ),
                    Size = React.useMemo(
                        function() -- Line: 36; upvalues: u7 (val)
                            return u7:map(function(a1) -- Line: 37
                                return UDim2.fromOffset(a1.size.X, a1.size.Y)
                            end)
                        end,
                        {u7}
                    ),
                }
            ),
        }
    )
end