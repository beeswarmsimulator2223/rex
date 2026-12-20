-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.CaptureItem
-- Decompile time: 5.52 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Badge = Foundation.Badge
local Checkbox = Foundation.Checkbox
local Text = Foundation.Text
local View = Foundation.View
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local getCaptureContent = require(MomentsCreation.Capture.getCaptureContent)
local getFormatTime = require(MomentsCreation.Utils.getFormatTime)
local isDmrReady = require(MomentsCreation.Capture.isDmrReady)
local FFlagMomentsGalleryCaptureOverlayUpdate = require(MomentsCreation.Flags.FFlagMomentsGalleryCaptureOverlayUpdate)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local useCallback = React.useCallback
local useMemo = React.useMemo
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), FFlagMomentsReframeTool (val), useMemo (val), isDmrReady (val), useCallback (val)
    -- upvalues: React (val), View (val), Foundation (val), GradientBackdrop (val)
    -- upvalues: FFlagMomentsGalleryCaptureOverlayUpdate (val), Checkbox (val), Badge (val), Text (val)
    -- upvalues: getFormatTime (val), getCaptureContent (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = false

    if FFlagMomentsReframeTool then
        v2 = {a1.dmrTagLabel, a1.capture}
        v4 = useMemo(
            function() -- Line: 50; upvalues: a1 (val), isDmrReady (upval)
                local v1 = false

                if a1.dmrTagLabel ~= nil then
                    v1 = isDmrReady(a1.capture)
                end

                return v1
            end,
            v2
        )
    end

    v2 = {a1.capture, a1.onActivated}
    local u18 = useCallback(
        function() -- Line: 55; upvalues: a1 (val)
            a1.onActivated(a1.capture)
        end,
        v2
    )
    local createElement = React.createElement
    local v5 = {tag = "size-full", onActivated = u18}
    v5.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v5.ZIndex = a1.zIndex
    local v6 = {
        GradientBackdrop = React.createElement(
            GradientBackdrop,
            {
                rotation = 270,
                startingTransparency = 0.6,
                zIndex = 2,
                anchorPoint = Vector2.new(0, 1),
                color3 = v3.Color.Common.Scrim.Color3,
                position = UDim2.fromScale(0, 1),
                size = UDim2.fromScale(1, 1),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {}

    if not a1.selected then
        v1 = nil
    else
        local createElement_4 = React.createElement
        local v8 = {
            isChecked = true,
            label = "",
            AnchorPoint = Vector2.new(1, 0),
            onActivated = function(a1) -- Line: 87; upvalues: u18 (val); types: a1: boolean
                u18()
            end,
            Position = UDim2.fromScale(1, 0),
        }
        local XSmall = if not FFlagMomentsGalleryCaptureOverlayUpdate then
            Foundation.Enums.InputSize.Small
        else
            Foundation.Enums.InputSize.XSmall
        v8.size = XSmall
        v1 = createElement_4(Checkbox, v8)
    end

    v7.SelectedIndicator = v1
    v7.DmrTag = if not FFlagMomentsReframeTool or not v4 then
        nil
    else
        React.createElement(
            Badge,
            {
                testId = "moments-capture-item-dmr-tag",
                size = Foundation.Enums.BadgeSize.XSmall,
                text = a1.dmrTagLabel,
                variant = Foundation.Enums.BadgeVariant.OverMedia,
            }
        )
    v7.TimeLengthShadow = if not FFlagMomentsGalleryCaptureOverlayUpdate
        or a1.capture.CaptureType ~= Enum.CaptureType.Video then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-label-medium",
                ZIndex = 1,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, 0, 1, 1),
                Text = getFormatTime(a1.capture.TimeLength),
                textStyle = v3.Color.Common.Shadow,
            }
        )
    v7.TimeLength = if a1.capture.CaptureType ~= Enum.CaptureType.Video then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "position-bottom-right anchor-bottom-right auto-xy text-label-medium content-emphasis",
                Text = getFormatTime(a1.capture.TimeLength),
                ZIndex = if not FFlagMomentsGalleryCaptureOverlayUpdate then nil else 2,
            }
        )
    v6.Overlay = createElement_3(
        View,
        {
            ZIndex = 3,
            tag = {
                ["size-full padding-small"] = FFlagMomentsGalleryCaptureOverlayUpdate,
                ["size-full padding-medium"] = not FFlagMomentsGalleryCaptureOverlayUpdate,
            },
        },
        v7
    )
    v6.CaptureThumbnail = React.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            ImageContent = getCaptureContent(a1.capture),
            ScaleType = Enum.ScaleType.Crop,
            Size = UDim2.fromScale(1, 1),
        }
    )

    return createElement(View, v5, v6)
end