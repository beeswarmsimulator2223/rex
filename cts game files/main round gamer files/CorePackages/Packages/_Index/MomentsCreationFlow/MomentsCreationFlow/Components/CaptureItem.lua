-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.CaptureItem
-- Decompile time: 3.66 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Checkbox = Foundation.Checkbox
local Text = Foundation.Text
local View = Foundation.View
local GradientBackdrop = MomentsCommon.GradientBackdrop
local getContentFromCapture = require(MomentsCreationFlow.Utils.getContentFromCapture)
local getFormatTime = MomentsCommon.Utils.getFormatTime
local useCallback = React.useCallback
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), useCallback (val), React (val), View (val), Foundation (val), GradientBackdrop (val)
    -- upvalues: Checkbox (val), Text (val), getFormatTime (val), getContentFromCapture (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = {a1.capture, a1.onActivated}
    local v3 = useCallback(
        function() -- Line: 32; upvalues: a1 (val)
            a1.onActivated(a1.capture)
        end,
        v2
    )

    return React.createElement(
        View,
        {
            tag = "size-full",
            onActivated = v3,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            ZIndex = a1.zIndex,
        },
        {
            GradientBackdrop = React.createElement(
                GradientBackdrop,
                {
                    rotation = 270,
                    startingTransparency = 0.6,
                    zIndex = 2,
                    anchorPoint = Vector2.new(0, 1),
                    color3 = v1.Color.Common.Scrim.Color3,
                    position = UDim2.fromScale(0, 1),
                    size = UDim2.fromScale(1, 1),
                }
            ),
            Overlay = React.createElement(
                View,
                {tag = "padding-medium size-full", ZIndex = 3},
                {
                    SelectedIndicator = if not a1.selected then
                        nil
                    else
                        React.createElement(
                            Checkbox,
                            {
                                isChecked = true,
                                AnchorPoint = Vector2.new(1, 0),
                                onActivated = v3,
                                Position = UDim2.fromScale(1, 0),
                                size = Foundation.Enums.InputSize.Small,
                            }
                        ),
                    TimeLength = if a1.capture.CaptureType ~= Enum.CaptureType.Video then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                tag = "anchor-bottom-right auto-xy content-emphasis position-bottom-right text-label-medium",
                                Text = getFormatTime(a1.capture.TimeLength),
                            }
                        ),
                }
            ),
            CaptureThumbnail = React.createElement(
                "ImageLabel",
                {
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    ImageContent = getContentFromCapture(a1.capture),
                    ScaleType = Enum.ScaleType.Crop,
                    Size = UDim2.fromScale(1, 1),
                }
            ),
        }
    )
end