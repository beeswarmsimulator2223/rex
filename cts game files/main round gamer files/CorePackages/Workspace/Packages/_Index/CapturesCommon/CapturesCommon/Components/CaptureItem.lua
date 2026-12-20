-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.CaptureItem
-- Decompile time: 3.95 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local CaptureType = require(Parent_2.Enums.CaptureType)
local MediaPlayer = require(Parent_2.Components.MediaPlayer)

require(Parent_2.Types)

local getCropSize = require(Parent_2.Utils.getCropSize)
local getFitSize = require(Parent_2.Utils.getFitSize)
local FFlagUseRbxStorageInCapturesCommon = require(Parent_2.Flags.FFlagUseRbxStorageInCapturesCommon)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), getFitSize (val), getCropSize (val), CaptureType (val)
    -- upvalues: FFlagUseRbxStorageInCapturesCommon (val), MediaPlayer (val)
    -- types: a1: table
    local u7, u8 = React.useState(Vector2.new(0, 0))
    local u15, u16 = React.useState(Vector2.new(0, 0))
    local v1, u24 = React.useState(UDim2.fromScale(1, 1))
    local v2 = React.useCallback(
        function(a1) -- Line: 30; upvalues: u16 (val)
            u16(a1.Resolution)
        end,
        {}
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 35; upvalues: u8 (val)
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    local v4 = {u7, u15}

    React.useEffect(
        function()
            -- Line: 39
            -- upvalues: a1 (val), u24 (val), getFitSize (upval), u7 (val), u15 (val), getCropSize (upval)
            if a1.scaleType == Enum.ScaleType.Fit then
                u24(getFitSize(u7, u15))
                return
            end

            u24(getCropSize(u7, u15))
        end,
        v4
    )

    local createElement = React.createElement
    v4 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Image = if a1.capture.type ~= CaptureType.Screenshot then
            if not FFlagUseRbxStorageInCapturesCommon then nil else a1.capture.thumbnailKey
        else
            a1.capture.contentId,
    }
    local scaleType = a1.scaleType or Enum.ScaleType.Crop
    v4.ScaleType = scaleType
    v4.Size = UDim2.fromScale(1, 1)
    local v5 = if FFlagUseRbxStorageInCapturesCommon then nil else v3
    v4[React.Change.AbsoluteSize] = v5
    v4[React.Event.Activated] = a1.onActivated
    local v6 = {Overlay = a1.overlay}
    v6.VideoPreview = if not FFlagUseRbxStorageInCapturesCommon
        or a1.capture.type ~= CaptureType.Video or not a1.shouldUseMediaPlayer then
        if FFlagUseRbxStorageInCapturesCommon or a1.capture.type ~= CaptureType.Video then
            nil
        else
            if not a1.shouldUseMediaPlayer or not a1.mediaPlayerProps then
                React.createElement(
                    "VideoFrame",
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Playing = a1.isVideoPlaying == true,
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = v1,
                        Video = a1.capture.contentId,
                        [React.Event.Loaded] = v2,
                    }
                )
            else
                React.createElement(MediaPlayer, a1.mediaPlayerProps)
    else
        if a1.mediaPlayerProps then
            React.createElement(MediaPlayer, a1.mediaPlayerProps)
        else
            if FFlagUseRbxStorageInCapturesCommon or a1.capture.type ~= CaptureType.Video then
                nil
            else
                if not a1.shouldUseMediaPlayer or not a1.mediaPlayerProps then
                    React.createElement(
                        "VideoFrame",
                        {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundTransparency = 1,
                            Playing = a1.isVideoPlaying == true,
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = v1,
                            Video = a1.capture.contentId,
                            [React.Event.Loaded] = v2,
                        }
                    )
                else
                    React.createElement(MediaPlayer, a1.mediaPlayerProps)

    return createElement("ImageButton", v4, v6)
end