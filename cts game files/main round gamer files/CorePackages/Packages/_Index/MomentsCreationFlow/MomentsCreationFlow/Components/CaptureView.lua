-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.CaptureView
-- Decompile time: 2.10 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Image = BuilderIcons.Icon.Image
local Icon = Foundation.Icon
local View = Foundation.View
local LoadableVideo = MomentsCommon.LoadableVideo
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 34
    -- upvalues: useTokens (val), React (val), View (val), Icon (val), Image (val), LoadableVideo (val), Dash (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()

    if not a1.capture then
        return React.createElement(
            View,
            {tag = "bg-shift-200 radius-large size-full"},
            {
                EmptyState = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 2,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        name = Image,
                        Position = UDim2.fromScale(0.5, 0.5),
                        size = v2.Size.Size_1200,
                        style = v2.Color.Shift.Shift_400,
                    }
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    local v3 = {
        UIPadding = if a1.scaleType ~= Enum.ScaleType.Fit then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 0),
                    PaddingBottom = UDim.new(0, 0),
                    PaddingLeft = UDim.new(0, 0),
                    PaddingRight = UDim.new(0, 0),
                }
            ),
        Overlay = React.createElement(
            React.Fragment,
            {},
            a1.children
        ),
        VideoPreview = if a1.capture.CaptureType ~= Enum.CaptureType.Video then
            nil
        else
            React.createElement(
                LoadableVideo,
                {
                    Looped = false,
                    Playing = true,
                    cornerRadius = v2.Radius.Large,
                    onLoaded = Dash.noop,
                    onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                    onResolutionChanged = a1.onResolutionChanged,
                    renderOnFailed = a1.onRenderFailed,
                    Size = UDim2.fromScale(1, 1),
                    scaleType = a1.scaleType,
                    videoRef = a1.playbackController.videoRef,
                }
            ),
    }

    if a1.capture.CaptureType ~= Enum.CaptureType.Screenshot then
        v1 = nil
    else
        local createElement_6 = React.createElement
        local v4 = {
            BackgroundTransparency = 1,
            ref = a1.playbackController.imageRef,
            ScaleType = a1.scaleType,
            Size = UDim2.fromScale(1, 1),
        }
        v4[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
        v1 = createElement_6("ImageLabel", v4)
    end

    v3.ImagePreview = v1

    return createElement_3(
        View,
        {tag = "size-full"},
        v3
    )
end