-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.TextOverlaySelectionControls
-- Decompile time: 5.71 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local FFlagMomentsTextOverlayV2Redesign = require(MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local View = Foundation.View
local Icon = Foundation.Icon
local BuilderIcons = if not FFlagMomentsTextOverlayV2Redesign then nil else require(Parent.BuilderIcons)
local useTextOverlayPreviewGestures = require(MomentsCommon.Hooks.useTextOverlayPreviewGestures)
local FFFFFF = Color3.fromHex("FFFFFF")
local u35 = Color3.fromHex("121215")
local u36 = {Transparency = 0}
u36.Color3 = Color3.fromHex("FFFFFF")
local u43 = UDim.new(1, 0)

local function createBorderCornerHandle(a1, a2, a3)
    -- Line: 44
    -- upvalues: React (val), FFFFFF (val), u43 (val)
    -- types: a1: string, a2: function, a3: boolean
    local v1 = true

    if a1 ~= "TL" then
        v1 = a1 == "BL"
    end

    local v2 = true

    if a1 ~= "TL" then
        v2 = a1 == "TR"
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(24, 24),
        },
        {
            Horizontal = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    AnchorPoint = Vector2.new(if not v1 then 1 else 0, 0.5),
                    BackgroundColor3 = FFFFFF,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(14, 3),
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = u43}
                    ),
                }
            ),
            Vertical = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    AnchorPoint = Vector2.new(0.5, if not v2 then 1 else 0),
                    BackgroundColor3 = FFFFFF,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(3, 14),
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = u43}
                    ),
                }
            ),
            HitArea = if not a3 then
                nil
            else
                React.createElement(
                    "ImageButton",
                    {
                        Active = true,
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        ZIndex = 11,
                        [React.Event.MouseButton1Down] = a2,
                    }
                ),
        }
    )
end

local function createZeroSizeCornerChrome(a1, a2, a3)
    -- Line: 99
    -- upvalues: React (val)
    -- types: a1: string, a3: boolean
    local v1, v2

    if a1 == "TL" then
        v1 = Vector2.new(0, 0)
        v2 = UDim2.fromScale(0, 0)
    elseif a1 == "TR" then
        v1 = Vector2.new(1, 0)
        v2 = UDim2.fromScale(1, 0)
    elseif a1 ~= "BL" then
        v1 = Vector2.new(1, 1)
        v2 = UDim2.fromScale(1, 1)
    else
        v1 = Vector2.new(0, 1)
        v2 = UDim2.fromScale(0, 1)
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = v1,
            Position = v2,
            Size = UDim2.fromOffset(0, 0),
            Visible = a3,
        },
        {Handle = a2}
    )
end

return function(a1)
    -- Line: 144
    -- upvalues: Responsive (val), useTextOverlayPreviewGestures (val), createZeroSizeCornerChrome (val)
    -- upvalues: createBorderCornerHandle (val), React (val), View (val), u35 (val), Foundation (val), Icon (val)
    -- upvalues: BuilderIcons (val), u36 (val)
    -- types: a1: table
    local v1
    local v2 = Responsive.usePreferredInput()
    local v3 = useTextOverlayPreviewGestures({
        enabled = true,
        selected = true,
        preferredInput = v2,
        containerRef = a1.containerRef,
        scale = a1.scale,
        rotation = a1.rotation,
        onScaleChanged = a1.onScaleChanged,
        onRotationChanged = a1.onRotationChanged,
    })
    local v4 = {
        HandleTL = createZeroSizeCornerChrome("TL", createBorderCornerHandle("TL", v3.onResizeHandleInputBegan, v2 == Responsive.Input.Pointer), a1.visible),
        HandleTR = createZeroSizeCornerChrome("TR", createBorderCornerHandle("TR", v3.onResizeHandleInputBegan, v1), a1.visible),
        HandleBL = createZeroSizeCornerChrome("BL", createBorderCornerHandle("BL", v3.onResizeHandleInputBegan, v1), a1.visible),
        HandleBR = createZeroSizeCornerChrome("BR", createBorderCornerHandle("BR", v3.onResizeHandleInputBegan, v1), a1.visible),
    }

    if v1 and a1.onRotationChanged ~= nil then
        local createElement = React.createElement
        local v5 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -a1.borderGap, 0, a1.borderGap),
            Size = UDim2.fromOffset(0, 0),
            Visible = a1.visible,
        }
        local v6 = {}
        local createElement_2 = React.createElement
        local v7 = {
            tag = "radius-circle",
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.5),
            backgroundStyle = {Transparency = 0, Color3 = u35},
            Position = UDim2.fromOffset(0, -28),
            Size = UDim2.fromOffset(32, 32),
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        }
        local v8 = {
            Glyph = React.createElement(
                Icon,
                {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    name = BuilderIcons.Icon.ArrowSpinClockwise,
                    size = Foundation.Enums.IconSize.Small,
                    style = u36,
                }
            ),
        }
        local createElement_4 = React.createElement
        local v9 = {
            Active = true,
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 11,
        }
        v9[React.Event.MouseButton1Down] = v3.onRotateHandleInputBegan
        v8.HitArea = createElement_4("ImageButton", v9)
        v6.RotateHandle = createElement_2(View, v7, v8)
        v4.RotateChrome = createElement("Frame", v5, v6)
    end

    return React.createElement(React.Fragment, nil, v4)
end