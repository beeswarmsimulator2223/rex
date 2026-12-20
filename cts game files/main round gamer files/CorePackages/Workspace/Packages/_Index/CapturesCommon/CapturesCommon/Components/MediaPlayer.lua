-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.MediaPlayer
-- Decompile time: 10.28 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Foundation = require(Parent_2.Foundation)
local React = require(Parent_2.React)
local ButtonSize = Foundation.Enums.ButtonSize
local Enums = Foundation.Enums
local IconButton = Foundation.IconButton
local StateLayerAffordance = Enums.StateLayerAffordance
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local LoadableVideo = require(Parent.Components.LoadableVideo)
local ProgressBar = require(Parent.Components.ProgressBar)

local function getCurrent(a1) -- Line: 49
    if typeof(a1) == "table" and a1.current ~= nil then
        return a1.current
    end

    return nil
end

return function(a1)
    -- Line: 56
    -- upvalues: React (val), RunService (val), View (val), StateLayerAffordance (val), IconButton (val)
    -- upvalues: ButtonSize (val), LoadableVideo (val), Text (val), ProgressBar (val), Foundation (val), Image (val)
    -- types: a1: table
    local u4, u5 = React.useState(0)
    local u9, u10 = React.useState(0)
    local u14, u15 = React.useState(false)
    local u19, u20 = React.useState(false)
    local u24, u25 = React.useState(false)
    local u29, u30 = React.useState(true)
    local useEffect = React.useEffect
    local v1 = {a1.videoRef, u29, u14}

    useEffect(
        function() -- Line: 64; upvalues: a1 (val), u15 (val), RunService (upval), u5 (val)
            local videoRef = a1.videoRef
            local current = if typeof(videoRef) ~= "table" then
                nil
            else
                if videoRef.current == nil then nil else videoRef.current

            if not current then
                return
            end

            local u13 = current.Played:Connect(function() -- Line: 70; upvalues: u15 (upval)
                u15(false)
            end)
            local u18 = current.Ended:Connect(function() -- Line: 74; upvalues: u15 (upval)
                u15(true)
            end)
            local u24 = RunService.RenderStepped:Connect(function() -- Line: 78; upvalues: u5 (upval), current (val)
                u5(current.TimePosition)
            end)

            return function() -- Line: 82; upvalues: u24 (val), u13 (val), u18 (val)
                u24:Disconnect()
                u13:Disconnect()
                u18:Disconnect()
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {a1.onLoaded, a1.videoRef}
    local v2 = useCallback(
        function(a1_2) -- Line: 89; upvalues: a1 (val), u10 (val)
            local current
            local videoRef = a1.videoRef

            if not (if typeof(videoRef) ~= "table" then
                nil
            else
                if videoRef.current == nil then nil else videoRef.current) then
                return
            end

            u10(current.TimeLength)
            a1.onLoaded(a1_2)
        end,
        v1
    )
    local v3 = {u29}
    local v4 = React.useCallback(
        function() -- Line: 99; upvalues: u30 (val), u29 (val)
            u30(not u29)
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {u14, a1.videoRef, u4, u9}
    v1 = useCallback_3(
        function() -- Line: 103; upvalues: a1 (val), u14 (val), u15 (val), u4 (val), u9 (val)
            local current
            local videoRef = a1.videoRef

            if not (if typeof(videoRef) ~= "table" then
                nil
            else
                if videoRef.current == nil then nil else videoRef.current) then
                return
            end

            if not u14 then
                current:Pause()
                u15(true)

                return
            end

            if (math.abs(u4 - u9)) <= 0.1 then
                current.TimePosition = 0
            end

            current:Play()
            u15(false)
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {u24, a1.onExpandCallback}
    v3 = useCallback_4(
        function() -- Line: 121; upvalues: a1 (val), u25 (val), u24 (val)
            if a1.onExpandCallback then
                a1.onExpandCallback()
            end

            u25(not u24)
        end,
        v6
    )
    local useCallback_5 = React.useCallback
    local v7 = {a1.videoRef}
    v5 = useCallback_5(
        function(a1_2) -- Line: 129; upvalues: a1 (val)
            local current
            local videoRef = a1.videoRef

            if not (if typeof(videoRef) ~= "table" then
                nil
            else
                if videoRef.current == nil then nil else videoRef.current) then
                return
            end

            current.TimePosition = current.TimeLength * a1_2
        end,
        v7
    )
    local useCallback_6 = React.useCallback
    local v8 = {u19, a1.onMuteCallback, a1.videoRef}
    v6 = useCallback_6(
        function() -- Line: 138; upvalues: a1 (val), u19 (val), u20 (val)
            local current

            if a1.onMuteCallback then
                a1.onMuteCallback()
            end

            local videoRef = a1.videoRef

            if not (if typeof(videoRef) ~= "table" then
                nil
            else
                if videoRef.current == nil then nil else videoRef.current) then
                return
            end

            current.Volume = if not u19 then 0 else 1
            u20(not u19)
        end,
        v8
    )
    v7 = not a1.Playing

    if v7 then
        v7 = false

        if a1.thumbnailImage ~= nil then
            v7 = a1.thumbnailImage ~= ""
        end
    end

    local VideoContent = if a1.Video then
        not (a1.Playing == nil) and a1.Playing or not a1.thumbnailImage
    else
        a1.VideoContent
            and (not (a1.Playing == nil) and a1.Playing or not a1.thumbnailImage)
    local createElement = React.createElement
    local v9 = {tag = "shrink size-full", onActivated = v4}
    v9.stateLayer = {affordance = StateLayerAffordance.None}
    v9.ZIndex = a1.ZIndex
    local v10 = {}
    local videoRef = a1.videoRef
    v10.HeaderBarContainer = if (if typeof(videoRef) ~= "table" then
        nil
    else
        if videoRef.current == nil then nil else videoRef.current)
        == nil
        or not a1.onExpandCallback or a1.isZooming or u29 or a1.isOverlayDisabled then
        nil
    else
        React.createElement(
            View,
            {
                tag = "anchor-top-center position-top-center size-full-0 auto-y padding-medium row align-x-right",
                ZIndex = 3,
            },
            {
                ExpandButton = React.createElement(
                    IconButton,
                    {
                        isDisabled = false,
                        LayoutOrder = 1,
                        icon = if not u24 then "icons/actions/previewExpand" else "icons/actions/previewShrink",
                        onActivated = v3,
                        size = ButtonSize.Medium,
                    }
                ),
            }
        )
    local v11 = if not VideoContent then
        React.createElement(
            View,
            {tag = "align-x-center align-y-center auto-xy items-center gap-medium"},
            {
                Text = React.createElement(
                    Text,
                    {Text = "No video to display", tag = "auto-xy"}
                ),
            }
        )
    else
        React.createElement(
            LoadableVideo,
            {
                AnchorPoint = a1.AnchorPoint,
                BackgroundTransparency = a1.BackgroundTransparency,
                cornerRadius = a1.cornerRadius,
                Looped = a1.Looped,
                onLoaded = v2,
                Playing = a1.Playing,
                Position = a1.Position,
                renderOnFailed = a1.renderOnFailed,
                scaleType = a1.scaleType,
                Size = a1.Size,
                Video = a1.Video,
                VideoContent = a1.VideoContent,
                videoRef = a1.videoRef,
            }
        )
    v10.VideoPreview = v11
    local videoRef_2 = a1.videoRef
    v10.ProgressBarContainer = if (if typeof(videoRef_2) ~= "table" then
        nil
    else
        if videoRef_2.current == nil then nil else videoRef_2.current)
        == nil
        or a1.isZooming or u29 or a1.isOverlayDisabled then
        nil
    else
        React.createElement(
            View,
            {tag = "anchor-bottom-center position-bottom-center size-full-0 auto-y", ZIndex = 3},
            {
                ProgressBar = React.createElement(
                    ProgressBar,
                    {
                        isMuted = u19,
                        isPlaying = not u14,
                        isTimeHidden = a1.isTimeHidden,
                        onMuteButtonActivated = v6,
                        onPlayButtonActivated = v1,
                        onProgressBarActivated = v5,
                        timePosition = u4,
                        timeLength = u9,
                    }
                ),
            }
        )
    v10.ShadowBlock = if u29 or a1.isOverlayDisabled then
        nil
    else
        React.createElement(
            View,
            {
                tag = "size-full-full",
                ZIndex = 2,
                backgroundStyle = {Transparency = 0.4, Color3 = Color3.fromRGB(0, 0, 0)},
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            }
        )

    if not v7 then
        v11 = nil
    else
        v11 = React.createElement(
            Image,
            {ZIndex = 2, Image = a1.thumbnailImage, Size = UDim2.fromScale(1, 1)},
            {
                UICorner = if not a1.cornerRadius then
                    nil
                else
                    React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, a1.cornerRadius)}
                    ),
            }
        )
    end

    v10.ThumbnailImage = v11

    return createElement(View, v9, v10)
end