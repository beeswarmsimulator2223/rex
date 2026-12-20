-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesGallery.GalleryItem
-- Decompile time: 6.69 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local CaptureType = require(Parent_2.Enums.CaptureType)
local CarouselOpened = require(Parent_2.Actions.CarouselOpened)
local EventNames = require(Parent_2.Analytics.EventNames)
local getContentFromObject = CapturesCommon.Utils.getContentFromObject
local getCropSize = CapturesCommon.Utils.getCropSize
local getFormatTime = require(Parent_2.Utils.getFormatTime)

require(Parent_2.Types)

local Text = Foundation.Text
local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1)
    -- Line: 30
    -- upvalues: useAnalytics (val), useDispatch (val), React (val), EventNames (val), CarouselOpened (val)
    -- upvalues: getCropSize (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val)
    -- upvalues: getContentFromObject (val), FFlagUseRbxstorageInGallery (val), Text (val), getFormatTime (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local u11, u12 = React.useState(Vector2.new(0, 0))
    local u19, u20 = React.useState(Vector2.new(0, 0))
    local v1, u28 = React.useState(UDim2.fromScale(1, 1))
    local v2 = React.useCallback(
        function() -- Line: 38; upvalues: u2 (val), EventNames (upval), u4 (val), CarouselOpened (upval), a1 (val)
            u2.fireEvent(EventNames.CapturesCarouselOpened)
            u4(CarouselOpened(a1.captureIndex))
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 43; upvalues: u12 (val)
            u12(a1.AbsoluteSize)
        end,
        {}
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 47; upvalues: u20 (val)
            u20(a1.Resolution)
        end,
        {}
    )
    local v5 = {u11, u19}

    React.useEffect(
        function() -- Line: 52; upvalues: u28 (val), getCropSize (upval), u11 (val), u19 (val)
            u28(getCropSize(u11, u19))
        end,
        v5
    )

    local createElement = React.createElement
    v5 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Image = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
            if a1.capture.type ~= CaptureType.Screenshot then
                if a1.capture.type ~= CaptureType.Video then
                    nil
                else
                    a1.capture.thumbnailKey
            else
                a1.capture.contentId
        else
            nil,
    }
    v5.ImageContent = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        nil
    else
        getContentFromObject(a1.capture)
    v5.ScaleType = Enum.ScaleType.Crop
    v5.Size = UDim2.fromScale(1, 1)
    local v6 = if FFlagUseRbxstorageInGallery then nil else v3
    v5[React.Change.AbsoluteSize] = v6
    v5[React.Event.Activated] = v2
    local v7 = {
        TimeLength = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
            if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                if not FFlagUseRbxstorageInGallery
                    or a1.capture.type ~= CaptureType.Video then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "text-title-large content-emphasis auto-xy size-full text-align-x-right text-align-y-bottom padding-x-small padding-y-xsmall",
                            Text = getFormatTime(a1.capture.videoCapture.TimeLength),
                        }
                    )
            else
                if a1.capture.CaptureType == Enum.CaptureType.Screenshot
                    or not FFlagUseRbxstorageInGallery
                        or a1.capture.type ~= CaptureType.Video then
                    nil
                else
                    React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "text-title-large content-emphasis auto-xy size-full text-align-x-right text-align-y-bottom padding-x-small padding-y-xsmall",
                            Text = getFormatTime(a1.capture.videoCapture.TimeLength),
                        }
                    )
        else
            if a1.capture.CaptureType == Enum.CaptureType.Video then
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "text-title-large content-emphasis auto-xy size-full text-align-x-right text-align-y-bottom padding-x-small padding-y-xsmall",
                        Text = getFormatTime(a1.capture.TimeLength),
                    }
                )
            else
                if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                    if not FFlagUseRbxstorageInGallery
                        or a1.capture.type ~= CaptureType.Video then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "text-title-large content-emphasis auto-xy size-full text-align-x-right text-align-y-bottom padding-x-small padding-y-xsmall",
                                Text = getFormatTime(a1.capture.videoCapture.TimeLength),
                            }
                        )
                else
                    if a1.capture.CaptureType == Enum.CaptureType.Screenshot
                        or not FFlagUseRbxstorageInGallery
                            or a1.capture.type ~= CaptureType.Video then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "text-title-large content-emphasis auto-xy size-full text-align-x-right text-align-y-bottom padding-x-small padding-y-xsmall",
                                Text = getFormatTime(a1.capture.videoCapture.TimeLength),
                            }
                        ),
    }
    v7.VideoPreview = if FFlagUseRbxstorageInGallery
        or a1.capture.type ~= CaptureType.Video then
        nil
    else
        React.createElement(
            "VideoFrame",
            {
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Playing = false,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = v1,
                Video = a1.capture.contentId,
                [React.Event.Loaded] = v4,
            }
        )

    return createElement("ImageButton", v5, v7)
end