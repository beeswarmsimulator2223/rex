-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.ComposerContainer
-- Decompile time: 6.19 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local View = Foundation.View
local useCallback = React.useCallback
local useScreenSize = require(Parent_2.Hooks.useScreenSize)
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local CaptureItem = require(Parent_2.Components.CaptureItem)

require(Parent_2.Types)

local u30 = Vector2.new(700, 500)

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), useScreenSize (val), useState (val), useCallback (val), u30 (val), React (val)
    -- upvalues: View (val), Foundation (val), Icon (val), CaptureItem (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useScreenSize()
    local v3, u8 = useState(v2)
    local v4 = {a1.onAbsoluteSizeChangedCallback}
    local v5 = useCallback(
        function(a1_2) -- Line: 37; upvalues: u8 (val), a1 (val); types: a1_2: userdata
            u8(a1_2.AbsoluteSize)
            a1.onAbsoluteSizeChangedCallback(a1_2)
        end,
        v4
    )
    local Y = v2.Y
    local X = v2.X
    local enableLargeScreenMode = a1.enableLargeScreenMode

    if enableLargeScreenMode then
        enableLargeScreenMode = false

        if u30.X < v3.X then
            enableLargeScreenMode = u30.Y < v3.Y
        end
    end

    local v6 = Y < X
    local v7 = if a1.children ~= nil then 0.6 else 1
    local createElement = React.createElement
    local v8 = {tag = "size-full-full bg-over-media-0", onAbsoluteSizeChanged = v5}
    v8.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {}
    local v11 = if not enableLargeScreenMode then
        UDim2.fromScale(1, 1)
    else
        UDim2.fromOffset(math.min(v3.X, u30.X), (math.min(v3.Y, u30.Y)))
    v10.Size = v11
    v10.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v10.tag = {
        ["anchor-center-center bg-surface-200 position-center-center"] = true,
        ["radius-large"] = enableLargeScreenMode,
    }
    v11 = {}
    local createElement_3 = React.createElement
    local v12 = {
        BackButtonContainer = React.createElement(
            View,
            {tag = "auto-xy bg-action-subtle", ZIndex = 2},
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = UDim.new(0, v1.Padding.Large),
                        PaddingLeft = UDim.new(0, v1.Padding.XXLarge),
                        PaddingRight = UDim.new(0, v1.Padding.Large),
                        PaddingTop = UDim.new(0, v1.Padding.XXLarge),
                    }
                ),
                BackButton = React.createElement(
                    View,
                    {
                        onActivated = a1.onCloseCallback,
                        tag = {["auto-xy bg-over-media-300 padding-medium radius-circle"] = true},
                    },
                    {
                        BackIcon = React.createElement(
                            Icon,
                            {
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                IconSize = Foundation.Enums.IconSize.Small,
                                name = if not enableLargeScreenMode then
                                    "icons/actions/cycleLeft"
                                else
                                    "icons/navigation/close",
                                Position = UDim2.fromScale(0.5, 0.5),
                                style = v1.Color.ActionEmphasis.Foreground,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    local v13 = {ZIndex = 1}
    local v14 = if not v6 then
        UDim2.fromScale(1, v7)
    else
        UDim2.new(v7, if not enableLargeScreenMode then 0 else v1.Padding.Large, 1, 0)
    v13.Size = v14
    v13.tag = {
        ["bg-surface-100 clip"] = true,
        ["padding-right-large"] = enableLargeScreenMode and a1.children ~= nil,
        ["radius-large"] = enableLargeScreenMode,
    }
    v12.CaptureContainer = createElement_8(
        View,
        v13,
        {
            CapturePreviewFrame = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "anchor-center-center bg-action-subtle position-center-center size-full-full",
                },
                {
                    CapturePreview = React.createElement(
                        CaptureItem,
                        {
                            isVideoPlaying = true,
                            capture = a1.capture,
                            onActivated = function() -- Line: 120
                            end,
                            scaleType = Enum.ScaleType.Fit,
                        }
                    ),
                }
            ),
        }
    )
    v12.ComposerBody = a1.children
    v11.ComposerContainer = createElement_3(
        View,
        {
            tag = {
                ["anchor-center-center bg-action-subtle position-center-center size-full-full"] = true,
                ["padding-right-large"] = enableLargeScreenMode,
            },
        },
        v12
    )
    v9.ComposerScreenContainer = createElement_2(View, v10, v11)

    return createElement(View, v8, v9)
end