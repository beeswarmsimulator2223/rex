-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourScrim
-- Decompile time: 6.41 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local useDeviceInsets = (require(Parent.Responsive)).useDeviceInsets

local function dimPanel(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: React (val)
    -- types: a1: string, a2: userdata, a3: userdata, a4: number?
    return React.createElement(
        "TextButton",
        {
            BorderSizePixel = 0,
            Active = true,
            AutoButtonColor = false,
            Selectable = false,
            Text = "",
            Name = a1,
            Position = a2,
            Size = a3,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = a4 or 0.5,
        }
    )
end

local function spotlightRing(a1, a2, a3, a4, a5)
    -- Line: 40
    -- upvalues: React (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number
    return React.createElement(
        "Frame",
        {
            Name = "SpotlightRing",
            BackgroundTransparency = 1,
            ZIndex = 2,
            Position = UDim2.fromOffset(a1, a2),
            Size = UDim2.fromOffset(a3 - a1, a4 - a2),
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a5)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {Transparency = 0.7, Thickness = 1, Color = Color3.new(1, 1, 1)}
            ),
        }
    )
end

local function cornerDim(a1, a2, a3, a4)
    -- Line: 57
    -- upvalues: React (val)
    -- types: a1: string, a2: userdata, a3: userdata, a4: number
    return React.createElement(
        "TextButton",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = true,
            AutoButtonColor = false,
            Selectable = false,
            Text = "",
            Name = a1,
            Position = a2,
            Size = UDim2.fromOffset(a4, a4),
        },
        {
            Mask = React.createElement(
                "ImageLabel",
                {
                    Image = "rbxasset://textures/ui/AvatarExperience/CircleCutoutLargeNoBorder.png",
                    ImageTransparency = 0.5,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ImageColor3 = Color3.new(0, 0, 0),
                    Position = a3,
                    Size = UDim2.fromOffset(a4 * 2, a4 * 2),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 82
    -- upvalues: useDeviceInsets (val), dimPanel (val), cornerDim (val), spotlightRing (val), React (val)
    -- types: a1: table
    local X, X_2, Y, Y_2, v1, v2
    local v3 = useDeviceInsets()
    local v4 = if a1.targetRect == nil then
        nil
    else
        Rect.new(a1.targetRect.Min.X + v3.left, a1.targetRect.Min.Y + v3.top, a1.targetRect.Max.X + v3.left, a1.targetRect.Max.Y + v3.top)

    if v4 ~= nil then
        if v4 ~= nil then
            X = v4.Min.X
            Y = v4.Min.Y
            X_2 = v4.Max.X
            Y_2 = v4.Max.Y
            v2 = math.min(X_2 - X, Y_2 - Y) / 2
            v1 = {
                Top = dimPanel("Top", UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, Y)),
                Bottom = dimPanel("Bottom", UDim2.new(0, 0, 0, Y_2), UDim2.new(1, 0, 1, -Y_2)),
                Left = dimPanel("Left", UDim2.new(0, 0, 0, Y), UDim2.new(0, X, 0, Y_2 - Y)),
                Right = dimPanel("Right", UDim2.new(0, X_2, 0, Y), UDim2.new(1, -X_2, 0, Y_2 - Y)),
                TopLeftCorner = cornerDim("TopLeftCorner", UDim2.fromOffset(X, Y), UDim2.fromOffset(0, 0), v2),
                TopRightCorner = cornerDim("TopRightCorner", UDim2.fromOffset(X_2 - v2, Y), UDim2.fromOffset(-v2, 0), v2),
                BottomLeftCorner = cornerDim("BottomLeftCorner", UDim2.fromOffset(X, Y_2 - v2), UDim2.fromOffset(0, -v2), v2),
                BottomRightCorner = cornerDim("BottomRightCorner", UDim2.fromOffset(X_2 - v2, Y_2 - v2), UDim2.fromOffset(-v2, -v2), v2),
                SpotlightRing = spotlightRing(X, Y, X_2, Y_2, v2),
            }
        else
            v1 = {
                Dim = dimPanel("Dim", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), if not a1.isTransparent then nil else 1),
            }
        end
    elseif a1.dimEndX ~= nil then
        v1 = {
            HomeDim = dimPanel("HomeDim", UDim2.fromScale(0, 0), UDim2.new(0, a1.dimEndX + v3.left, 1, 0)),
        }
    elseif v4 ~= nil then
        X = v4.Min.X
        Y = v4.Min.Y
        X_2 = v4.Max.X
        Y_2 = v4.Max.Y
        v2 = math.min(X_2 - X, Y_2 - Y) / 2
        v1 = {
            Top = dimPanel("Top", UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, Y)),
            Bottom = dimPanel("Bottom", UDim2.new(0, 0, 0, Y_2), UDim2.new(1, 0, 1, -Y_2)),
            Left = dimPanel("Left", UDim2.new(0, 0, 0, Y), UDim2.new(0, X, 0, Y_2 - Y)),
            Right = dimPanel("Right", UDim2.new(0, X_2, 0, Y), UDim2.new(1, -X_2, 0, Y_2 - Y)),
            TopLeftCorner = cornerDim("TopLeftCorner", UDim2.fromOffset(X, Y), UDim2.fromOffset(0, 0), v2),
            TopRightCorner = cornerDim("TopRightCorner", UDim2.fromOffset(X_2 - v2, Y), UDim2.fromOffset(-v2, 0), v2),
            BottomLeftCorner = cornerDim("BottomLeftCorner", UDim2.fromOffset(X, Y_2 - v2), UDim2.fromOffset(0, -v2), v2),
            BottomRightCorner = cornerDim("BottomRightCorner", UDim2.fromOffset(X_2 - v2, Y_2 - v2), UDim2.fromOffset(-v2, -v2), v2),
            SpotlightRing = spotlightRing(X, Y, X_2, Y_2, v2),
        }
    else
        v1 = {
            Dim = dimPanel("Dim", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), if not a1.isTransparent then nil else 1),
        }
    end

    return React.createElement(
        "Frame",
        {
            Name = "SplitPaneEducationalTourScrim",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(-v3.left, -v3.top),
            Size = UDim2.new(1, v3.left + v3.right, 1, v3.top + v3.bottom),
        },
        v1
    )
end