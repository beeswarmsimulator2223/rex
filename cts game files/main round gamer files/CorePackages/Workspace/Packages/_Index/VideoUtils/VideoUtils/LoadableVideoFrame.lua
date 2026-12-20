-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.LoadableVideoFrame
-- Decompile time: 27.04 ms

local ContentProvider = game:GetService("ContentProvider")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local EditedVideoFrame = require(VideoUtils.EditedVideoFrame)
local VideoFrameWrapper = require(VideoUtils.VideoFrameWrapper)
local getAuthorizedVideoUri = require(VideoUtils.getAuthorizedVideoUri)
local ArgCheck = require(Parent.ArgCheck)
local LoadableImage = require(Parent.UIBlox).App.Loading.LoadableImage
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local getVideoEdits = require(script.Parent.getVideoEdits)
local FFlagLuaAppEdpMediaGalleryAutoAdvance = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryAutoAdvance
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppEdpConsoleMediaGalleryVideo = require(Parent.SharedFlags).FFlagLuaAppEdpConsoleMediaGalleryVideo
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppHomePageFirstImageLoadObserver = require(Parent.SharedFlags).FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppVideoLoadFailureFallback = require(Parent.SharedFlags).FFlagLuaAppVideoLoadFailureFallback
local FFlagLuaAppVideoPlayerTrimAndMusic = require(Parent.SharedFlags).FFlagLuaAppVideoPlayerTrimAndMusic
local FFlagPromptsVideoSheetSupport = (require(Parent.SharedFlags)).FFlagPromptsVideoSheetSupport

local function LoadableVideoFrame(a1, a2)
    -- Line: 55
    -- upvalues: React (val), FFlagLuaAppVideoLoadFailureFallback (val), FFlagLuaAppEdpMediaGalleryAutoAdvance (val)
    -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (val), FFlagLuaAppEdpConsoleMediaGalleryVideo (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), FFlagLuaAppHomeMomentVideoFallback (val)
    -- upvalues: getAuthorizedVideoUri (val), ContentProvider (val), ArgCheck (val)
    -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (val), getVideoEdits (val), FFlagPromptsVideoSheetSupport (val)
    -- upvalues: FFlagLuaAppHomePageFirstImageLoadObserver (val), EditedVideoFrame (val), VideoFrameWrapper (val)
    -- upvalues: LoadableImage (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local useCallback_2, v1, v2
    local v3, u6 = React.useState(false)
    local v4 = nil
    local u18 = nil
    local u23 = nil
    local u28 = nil

    if FFlagLuaAppVideoLoadFailureFallback then
        local v5, v6 = React.useState(false)
        v4 = v5
        u18 = v6
        u23 = React.useRef(nil)
        u28 = React.useRef(a1.onVideoLoadFailed)
        u28.current = a1.onVideoLoadFailed
    end

    local u37 = if FFlagLuaAppEdpMediaGalleryAutoAdvance then
        nil
    else
        if FFlagLuaAppEdpMediaGalleryFullScreen then
            nil
        else
            if FFlagLuaAppEdpConsoleMediaGalleryVideo then
                nil
            else
                if not FFlagLuaAppEnableNxMRoduxApportioning then React.useRef(nil) else nil
    local u42 = React.useRef(nil)

    if not a1.shouldStartPlayback then
        if not a1.shouldStartPlayback then
            u42.current = nil
        end
    elseif u42.current == nil then
        u42.current = tick()
    elseif not a1.shouldStartPlayback then
        u42.current = nil
    end

    local v7 = false

    if a1.thumbnail ~= nil then
        v7 = a1.thumbnail ~= ""
    end

    local video = nil

    if FFlagLuaAppVideoLoadFailureFallback then
        video = if not FFlagLuaAppHomeMomentVideoFallback then
            a1.video
        else
            getAuthorizedVideoUri(a1.video, a1.accessContext)
        local useEffect = React.useEffect
        v1 = {video, a1.shouldStartPlayback, u23, u28}

        useEffect(
            function()
                -- Line: 94
                -- upvalues: u18 (ref), a1 (val), video (ref), u23 (ref), u28 (ref), ContentProvider (upval)
                u18(false)

                if a1.shouldStartPlayback and video ~= "" then
                    local u6 = {finished = false, failed = false}
                    u23.current = u6

                    local function onFetchStatus(a1) -- Line: 103; upvalues: u6 (val), u18 (upval), u28 (upval)
                        if u6.finished then
                            return
                        end

                        if a1 ~= Enum.AssetFetchStatus.Failure
                            and a1 ~= Enum.AssetFetchStatus.TimedOut then
                            return
                        end

                        u6.finished = true
                        u6.failed = true

                        if u6.connection then
                            u6.connection:Disconnect()
                        end

                        u18(true)

                        if u28.current then
                            u28.current(a1.Name)
                        end
                    end

                    u6.connection = (ContentProvider:GetAssetFetchStatusChangedSignal(video)):Connect(onFetchStatus)

                    onFetchStatus(ContentProvider:GetAssetFetchStatus(video))

                    return function() -- Line: 124; upvalues: u6 (val), u23 (upval)
                        u6.finished = true
                        u23.current = nil

                        if u6.connection then
                            u6.connection:Disconnect()
                        end
                    end
                end

                return nil
            end,
            v1
        )
    end

    local useCallback = React.useCallback

    local function v8()
        -- Line: 135
        -- upvalues: FFlagLuaAppVideoLoadFailureFallback (upval), u23 (ref)
        -- upvalues: FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), FFlagLuaAppEdpMediaGalleryFullScreen (upval)
        -- upvalues: FFlagLuaAppEdpConsoleMediaGalleryVideo (upval), FFlagLuaAppEnableNxMRoduxApportioning (upval)
        -- upvalues: a2 (val), u37 (val), ArgCheck (upval), u42 (val), a1 (val)
        -- upvalues: FFlagLuaAppVideoPlayerTrimAndMusic (upval), getVideoEdits (upval), u6 (val)
        if FFlagLuaAppVideoLoadFailureFallback and u23.current then
            local current = u23.current

            if current.failed then
                return
            end

            current.finished = true

            if current.connection then
                current.connection:Disconnect()
            end
        end

        local current_2 = nil

        if FFlagLuaAppEdpMediaGalleryAutoAdvance
            or FFlagLuaAppEdpMediaGalleryFullScreen
            or FFlagLuaAppEdpConsoleMediaGalleryVideo then
            if typeof(a2) ~= "table" then
                warn((("unsupported ref type: %*"):format((typeof(a2)))))
            else
                current_2 = a2.current
            end
        elseif not FFlagLuaAppEnableNxMRoduxApportioning then
            current_2 = u37.current
        elseif typeof(a2) ~= "table" then
            warn((("unsupported ref type: %*"):format((typeof(a2)))))
        else
            current_2 = a2.current
        end

        if current_2 ~= nil then
            local v1 = tick()
            ArgCheck.assert(u42.current and u42.current <= v1)

            local v2 = if not u42.current then
                -1
            else
                if not (u42.current <= v1) then -1 else v1 - u42.current

            if a1.onVideoLoaded then
                local TimeLength

                if not FFlagLuaAppVideoPlayerTrimAndMusic
                    or not a1.edits
                    or not a1.edits.trim then
                    TimeLength = current_2.TimeLength
                else
                    local v3, v4 = getVideoEdits.getPlaybackRange(current_2.TimeLength, a1.edits.trim)
                    TimeLength = v4 - v3
                end

                a1.onVideoLoaded(if not FFlagLuaAppVideoPlayerTrimAndMusic then current_2.TimeLength else TimeLength, v2)
            end

            u6(true)
        end
    end

    v1 = {
        a1.onVideoLoaded,
        if not FFlagLuaAppVideoPlayerTrimAndMusic then
            nil
        else
            if not a1.edits then
                nil
            else
                if not a1.edits.trim then nil else a1.edits.trim.startTime,
        if not FFlagLuaAppVideoPlayerTrimAndMusic then
            nil
        else
            if not a1.edits then
                nil
            else
                if not a1.edits.trim then nil else a1.edits.trim.endTime,
        if FFlagLuaAppEdpMediaGalleryAutoAdvance then
            a2
        else
            if FFlagLuaAppEdpMediaGalleryFullScreen then
                a2
            else
                if FFlagLuaAppEdpConsoleMediaGalleryVideo then
                    a2
                else
                    if not FFlagLuaAppEnableNxMRoduxApportioning then u37 else a2,
    }
    v1[5] = u42
    v1[6] = if not FFlagLuaAppVideoLoadFailureFallback then nil else u23
    local v9 = useCallback(v8, v1)

    if FFlagLuaAppEdpMediaGalleryAutoAdvance then
        useCallback_2 = React.useCallback
        v2 = {a1.onVideoEnded, a1.onExclusiveVideoEnded}
        v8 = useCallback_2(
            function()
                -- Line: 214
                -- upvalues: FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (val)
                -- upvalues: FFlagPromptsVideoSheetSupport (upval)
                if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoEnded then
                    a1.onVideoEnded()
                end

                if FFlagPromptsVideoSheetSupport and a1.onExclusiveVideoEnded then
                    a1.onExclusiveVideoEnded()
                end
            end,
            v2
        )
    elseif not FFlagPromptsVideoSheetSupport then
        v8 = nil
    else
        useCallback_2 = React.useCallback
        v2 = {a1.onVideoEnded, a1.onExclusiveVideoEnded}
        v8 = useCallback_2(
            function()
                -- Line: 214
                -- upvalues: FFlagLuaAppEdpMediaGalleryAutoAdvance (upval), a1 (val)
                -- upvalues: FFlagPromptsVideoSheetSupport (upval)
                if FFlagLuaAppEdpMediaGalleryAutoAdvance and a1.onVideoEnded then
                    a1.onVideoEnded()
                end

                if FFlagPromptsVideoSheetSupport and a1.onExclusiveVideoEnded then
                    a1.onExclusiveVideoEnded()
                end
            end,
            v2
        )
    end

    local useCallback_3 = React.useCallback
    local v10 = {a1.onVideoLooped}
    v1 = useCallback_3(
        function() -- Line: 224; upvalues: a1 (val)
            if a1.onVideoLooped then
                a1.onVideoLooped()
            end
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {}
    local v12 = if not FFlagLuaAppHomePageFirstImageLoadObserver then nil else "observed-image"
    v11[React.Tag] = v12
    v11.Size = UDim2.fromScale(1, 1)
    v11.BackgroundTransparency = 1
    v11.BorderSizePixel = 0
    v11.ClipsDescendants = true
    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = if not FFlagLuaAppVideoPlayerTrimAndMusic then
        VideoFrameWrapper
    else
        if not a1.edits then VideoFrameWrapper else EditedVideoFrame
    local v15 = {
        zIndex = 4,
        videoFrameRef = if FFlagLuaAppEdpMediaGalleryAutoAdvance then
            a2
        else
            if FFlagLuaAppEdpMediaGalleryFullScreen then
                a2
            else
                if FFlagLuaAppEdpConsoleMediaGalleryVideo then
                    a2
                else
                    if not FFlagLuaAppEnableNxMRoduxApportioning then u37 else a2,
    }
    local video_2 = if not FFlagLuaAppVideoLoadFailureFallback then
        if not FFlagLuaAppHomeMomentVideoFallback then
            a1.video
        else
            getAuthorizedVideoUri(a1.video, a1.accessContext)
    else
        video
    v15.video = video_2
    local shouldStartPlayback = a1.shouldStartPlayback
        and (if not FFlagLuaAppVideoLoadFailureFallback then true else not v4)
    v15.isPlaying = shouldStartPlayback
    v15.looped = a1.looped
    v15.edits = if not FFlagLuaAppVideoPlayerTrimAndMusic then nil else a1.edits
    v15.volume = if not a1.muted then nil else 0
    v15.onLoaded = v9
    v15.onLooped = v1
    v15.onEnded = if FFlagLuaAppEdpMediaGalleryAutoAdvance then
        v8
    else
        if not FFlagPromptsVideoSheetSupport then nil else v8
    v15.cornerRadius = a1.cornerRadius
    v13.VideoFrame = createElement_2(v14, v15)

    if a1.thumbnailComponentOverride then
        v12 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
            },
            {Thumbnail = a1.thumbnailComponentOverride}
        )
    elseif not v7 then
        v12 = nil
    else
        local createElement_4 = React.createElement
        v15 = {
            BackgroundTransparency = 1,
            showFailedStateWhenLoadingFailed = true,
            useShimmerAnimationWhileLoading = true,
            ZIndex = 2,
            Image = a1.thumbnail,
        }
        v15.Size = UDim2.new(1, 0, 1, if a1.ScaleType ~= Enum.ScaleType.Tile then 0 else a1.cornerRadius)
        v15.cornerRadius = UDim.new(0, a1.cornerRadius)
        v15.ScaleType = a1.ScaleType
        v15.TileSize = if a1.ScaleType ~= Enum.ScaleType.Tile then
            nil
        else
            if not a1.cornerRadius then nil else UDim2.new(1, 0, 1, -a1.cornerRadius)
        v12 = createElement_4(LoadableImage, v15)
    end

    v13.VideoThumbnail = v12
    v13.Skeleton = if not a1.shouldStartPlayback
        or v3 or not (if not FFlagLuaAppVideoLoadFailureFallback then true else not v4) then
        nil
    else
        React.createElement(
            Skeleton,
            {
                ZIndex = 3,
                Size = UDim2.fromScale(1, 1),
                radius = if not a1.cornerRadius then nil else Radius.Medium,
            }
        )

    return (createElement("Frame", v11, v13))
end

if not FFlagLuaAppEdpMediaGalleryAutoAdvance
    and not FFlagLuaAppEdpMediaGalleryFullScreen
    and not FFlagLuaAppEdpConsoleMediaGalleryVideo
    and not FFlagLuaAppEnableNxMRoduxApportioning then
    return LoadableVideoFrame
end

return React.forwardRef(LoadableVideoFrame)