-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureManager.CaptureManagerItem
-- Decompile time: 16.60 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Images = require(Parent.UIBlox).App.ImageSet.Images
local Text = Foundation.Text
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local CaptureType = require(Parent_2.Enums.CaptureType)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local getContentFromObject = CapturesCommon.Utils.getContentFromObject
local getCropSize = CapturesCommon.Utils.getCropSize
local getFormatTime = require(Parent_2.Utils.getFormatTime)
local SelectCapture = require(Parent_2.Thunks.SelectCapture)

require(Parent_2.Types)

local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1)
    -- Line: 43
    -- upvalues: useAnalytics (val), useDispatch (val), React (val), useSelector (val), Constants (val)
    -- upvalues: EventNames (val), SelectCapture (val), getCropSize (val), Cryo (val)
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val)
    -- upvalues: FFlagUseRbxstorageInGallery (val), getContentFromObject (val), Checkbox (val), Images (val), Text (val)
    -- upvalues: getFormatTime (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local u11, u12 = React.useState(Vector2.new(0, 0))
    local u19, u20 = React.useState(Vector2.new(0, 0))
    local v1, u28 = React.useState(UDim2.fromScale(1, 1))
    local u32, u33 = React.useState(false)
    local u36 = useSelector(function(a1) -- Line: 51; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CaptureManager.SelectedCaptures
    end)
    local useCallback = React.useCallback
    local v2 = {u32, a1.capture}
    local v3 = useCallback(
        function()
            -- Line: 55
            -- upvalues: u33 (val), u32 (val), u2 (val), EventNames (upval), u4 (val), SelectCapture (upval), a1 (val)
            u33(not u32)
            u2.fireEvent(EventNames.CapturesManagerItemActivated)
            u4(SelectCapture(a1.capture))
        end,
        v2
    )
    local v4 = React.useCallback(
        function(a1) -- Line: 61; upvalues: u12 (val)
            u12(a1.AbsoluteSize)
        end,
        {}
    )
    v2 = React.useCallback(
        function(a1) -- Line: 65; upvalues: u20 (val)
            u20(a1.Resolution)
        end,
        {}
    )
    local v5 = {u11, u19}

    React.useEffect(
        function() -- Line: 70; upvalues: u28 (val), getCropSize (upval), u11 (val), u19 (val)
            u28(getCropSize(u11, u19))
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {u36, a1.capture}

    useEffect_2(
        function() -- Line: 74; upvalues: u33 (val), Cryo (upval), u36 (val), a1 (val)
            u33(Cryo.List.find(u36, a1.capture) ~= nil)
        end,
        v5
    )

    local createElement = React.createElement
    v5 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Image = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
            if a1.capture.type ~= CaptureType.Screenshot then
                if not FFlagUseRbxstorageInGallery then nil else a1.capture.thumbnailKey
            else
                a1.capture.contentId
        else
            nil,
    }
    v5.ImageContent = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        nil
    else
        getContentFromObject(a1.capture)
    v5.ImageTransparency = if not u32 then 0 else 0.5
    v5.ScaleType = Enum.ScaleType.Crop
    v5.Size = UDim2.fromScale(1, 1)
    local v6 = if FFlagUseRbxstorageInGallery then nil else v4
    v5[React.Change.AbsoluteSize] = v6
    v5[React.Event.Activated] = v3
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Position = UDim2.new(1, -34, 0, 8),
        Size = UDim2.fromOffset(26, 26),
    }
    local v9 = {}
    local v10 = if not u32 then
        React.createElement(
            "ImageButton",
            {
                BackgroundTransparency = 1,
                Image = Images["squircles/hollow"].Image,
                ImageRectOffset = Images["squircles/hollow"].ImageRectOffset,
                ImageRectSize = Images["squircles/hollow"].ImageRectSize,
                ImageTransparency = 0.7,
                Size = UDim2.fromOffset(26, 26),
                [React.Event.Activated] = v3,
            }
        )
    else
        React.createElement(
            Checkbox,
            {
                isChecked = true,
                isDisabled = false,
                LayoutOrder = 1,
                label = "",
                onActivated = v3,
            }
        )
    v9.Checkbox = v10
    v7.CheckboxFrame = createElement_2("Frame", v8, v9)
    v7.TimeLength = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        if not FFlagEnableCapturesGalleryRetrievalCoreScript then
            if not FFlagUseRbxstorageInGallery or a1.capture.type ~= CaptureType.Video then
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
                or not FFlagUseRbxstorageInGallery or a1.capture.type ~= CaptureType.Video then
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
                    )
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
                [React.Event.Loaded] = v2,
            }
        )

    return createElement("ImageButton", v5, v7)
end