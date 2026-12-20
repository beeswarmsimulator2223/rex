-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.LibraryWorldBackdropView
-- Decompile time: 4.45 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View

local function renderPanel(a1, a2, a3, a4, a5)
    -- Line: 19
    -- upvalues: React (val), View (val)
    -- types: a1: string, a3: Rect, a4: function, a5: function
    local u10 = if a1 ~= "Top" then UDim2.new() else UDim2.fromScale(1, 1)
    local createElement = React.createElement
    local v1 = {
        Position = if a2 == nil then
            nil
        else
            a2:map(function(a1) -- Line: 29; upvalues: a4 (val); types: a1: userdata?
                if a1 ~= nil then
                    return (a4(a1))
                end

                return (UDim2.new())
            end),
    }
    local v2 = if a2 == nil then
        u10
    else
        a2:map(function(a1) -- Line: 34; upvalues: a5 (val), u10 (val); types: a1: userdata?
            if a1 ~= nil then
                return (a5(a1))
            end

            return u10
        end)
    v1.Size = v2
    v1.backgroundStyle = {Transparency = 0, Color3 = a3}
    v1.testId = ("Library.WorldBackdrop.%*"):format(a1)

    return createElement(View, v1)
end

return function(a1) -- Line: 46; upvalues: React (val), View (val), renderPanel (val); types: a1: table
    local hole = a1.hole
    local v1 = a1.progress:map(function(a1_2) -- Line: 48; upvalues: a1 (val); types: a1_2: number
        return a1.cornerRadius * (1 - math.clamp(a1_2, 0, 1))
    end)

    return React.createElement(
        View,
        {
            tag = "size-full clip",
            testId = "Library.WorldBackdrop",
            Visible = a1.Visible,
            ZIndex = a1.ZIndex,
            GroupTransparency = a1.transparency,
        },
        {
            Top = renderPanel(
                "Top",
                hole,
                a1.color,
                function() -- Line: 58
                    return UDim2.new()
                end,
                function(a1) -- Line: 60
                    return UDim2.new(1, 0, 0, (math.max(0, a1.Min.Y)))
                end
            ),
            Bottom = renderPanel(
                "Bottom",
                hole,
                a1.color,
                function(a1) -- Line: 63
                    return UDim2.fromOffset(0, a1.Max.Y)
                end,
                function(a1) -- Line: 65
                    return UDim2.new(1, 0, 1, (math.max(0, -a1.Max.Y)))
                end
            ),
            Left = renderPanel(
                "Left",
                hole,
                a1.color,
                function(a1) -- Line: 68
                    return UDim2.fromOffset(0, a1.Min.Y)
                end,
                function(a1) -- Line: 70
                    return UDim2.fromOffset(math.max(0, a1.Min.X), (math.max(0, a1.Height)))
                end
            ),
            Right = renderPanel(
                "Right",
                hole,
                a1.color,
                function(a1) -- Line: 73
                    return UDim2.fromOffset(a1.Max.X, a1.Min.Y)
                end,
                function(a1) -- Line: 75
                    return UDim2.new(1, math.max(0, -a1.Max.X), 0, (math.max(0, a1.Height)))
                end
            ),
            Corners = if hole == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        testId = "Library.WorldBackdrop.Corners",
                        Visible = hole:map(function(a1) -- Line: 80; types: a1: userdata?
                            return a1 ~= nil
                        end),
                        Position = hole:map(function(a1) -- Line: 83; types: a1: userdata?
                            if a1 ~= nil then
                                return (UDim2.fromOffset(a1.Min.X, a1.Min.Y))
                            end

                            return (UDim2.new())
                        end),
                        Size = hole:map(function(a1) -- Line: 86; types: a1: userdata?
                            if a1 ~= nil then
                                return (UDim2.fromOffset(a1.Width, a1.Height))
                            end

                            return (UDim2.new())
                        end),
                        backgroundStyle = {Transparency = 1},
                        cornerRadius = v1:map(function(a1) -- Line: 90; types: a1: number
                            return UDim.new(0, a1)
                        end),
                        stroke = {
                            Transparency = 0,
                            Color = a1.color,
                            Thickness = v1,
                            BorderStrokePosition = Enum.BorderStrokePosition.Outer,
                        },
                    }
                ),
        }
    )
end