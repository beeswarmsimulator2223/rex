-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesCarousel.CarouselItem
-- Decompile time: 37.55 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local CapturesCommon = require(Parent.CapturesCommon)
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local memoize = AppCommonLib.memoize
local useScreenSize = RobloxAppHooks.useScreenSize
local useStyle = UIBlox.Core.Style.useStyle
local CaptureType = require(Parent_2.Enums.CaptureType)
local getContentFromObject = CapturesCommon.Utils.getContentFromObject
local getCaptureSize = require(Parent_2.Utils.getCaptureSize)
local MediaPlayer = CapturesCommon.Components.MediaPlayer

require(Parent_2.Types)

local FFlagUseMediaPlayerInCarousel = require(Parent.SharedFlags).FFlagUseMediaPlayerInCarousel
local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local u64 = memoize(function(a1, a2) -- Line: 34; types: a1: userdata, a2: userdata
    local v1 = a1.X / a1.Y
    local X = a2.X
    local Y = math.floor(X / v1)

    if a2.Y < Y then
        X = math.floor(a2.Y * v1)
    end

    return Vector2.new(X, Y)
end)

local function getDeleteTransitionSize(a1) -- Line: 48
    return UDim2.fromScale(a1, a1)
end

local function getDeleteTransitionTransparency(a1) -- Line: 52; upvalues: UserGameSettings (val)
    if UserGameSettings.ReducedMotion then
        return a1
    end

    return 1
end

local function getCapturesItemSize(a1) -- Line: 56; upvalues: UserGameSettings (val)
    if UserGameSettings.ReducedMotion then
        return (UDim2.fromScale(1, 1))
    end

    return (UDim2.fromScale(a1, a1))
end

local function getFullScreenSize(a1, a2) -- Line: 60
    local v1 = a1.X / a1.Y
    local v2 = a2.X / v1

    if v2 <= a2.Y then
        return UDim2.fromOffset(a2.X, v2)
    end

    return UDim2.fromOffset(a2.Y * v1, a2.Y)
end

return function(a1)
    -- Line: 87
    -- upvalues: useStyle (val), React (val), useScreenSize (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureType (val), getCaptureSize (val), u64 (val), UserGameSettings (val)
    -- upvalues: FFlagCapturesCarouselMomentsButton (val), FFlagUseMediaPlayerInCarousel (val)
    -- upvalues: getContentFromObject (val), getCapturesItemSize (val), MediaPlayer (val)
    -- upvalues: FFlagUseRbxstorageInGallery (val), getDeleteTransitionTransparency (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local v5 = useStyle()
    local itemSize = a1.itemSize
    local u7, u8 = React.useBinding(0)
    local u15, u16 = React.useState(Vector2.new(0, 0))
    local u18 = useScreenSize()
    local u22 = React.useRef(nil)
    local u26 = React.useRef(nil)
    local u30, u31 = React.useState(false)
    local imagePadding = a1.imagePadding
    local itemIndex = a1.itemIndex
    local v6 = {u8}
    local v7 = React.useCallback(
        function(a1) -- Line: 101; upvalues: u8 (val)
            u8(a1.AbsolutePosition.X)
        end,
        v6
    )

    React.useEffect(
        function() -- Line: 105; upvalues: u26 (val)
            return function() -- Line: 106; upvalues: u26 (upval)
                if u26.current then
                    u26.current.Video = ""
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v8 = {itemSize, a1.capture}

    useEffect_2(
        function()
            -- Line: 113
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), a1 (val), u16 (val), itemSize (val)
            -- upvalues: CaptureType (upval), getCaptureSize (upval)
            if FFlagEnableCapturesGalleryRetrievalCoreScript then
                if a1.capture.CaptureType == Enum.CaptureType.Screenshot then
                    u16(itemSize)
                end

                return
            end

            if a1.capture.type == CaptureType.Video then
                return
            end

            task.spawn(function()
                -- Line: 125
                -- upvalues: getCaptureSize (upval), a1 (upval), u16 (upval), itemSize (upval)
                local v1 = getCaptureSize(a1.capture.contentId)

                if v1 then
                    u16(v1)
                    return
                end

                u16(itemSize)
            end)
        end,
        v8
    )

    local v9 = React.useCallback(
        function(a1) -- Line: 136; upvalues: u26 (val), u16 (val); types: a1: userdata
            u26.current = a1
            local Resolution = a1.Resolution

            u16(Vector2.new(Resolution.X, Resolution.Y))
        end,
        {}
    )
    local v10 = {itemSize, itemIndex, u18}
    local u64_2 = React.useCallback(
        function(a1) -- Line: 142; upvalues: itemSize (val), u18 (val); types: a1: number
            local v1 = itemSize.X / 2
            local v2 = u18.X / 2
            local v3 = a1 + v1
            local v4 = math.abs(v2 - v3)
            v4 = if not (v4 < 25) then v4 - 25 else 0

            return (math.sign(v2 - v3)), (math.min(1, v4 / (itemSize.X - 25)))
        end,
        v10
    )
    local useCallback_4 = React.useCallback
    local v11 = {u15, itemSize, a1.unfocusedSizeMultiplier, u64_2}
    local u73 = useCallback_4(
        function(a1_2)
            -- Line: 160
            -- upvalues: u64_2 (val), u64 (upval), u15 (val), itemSize (val), a1 (val)
            -- types: a1_2: number
            local v1
            _, v1 = u64_2(a1_2)
            local v2 = u64(u15, itemSize)

            if v1 == 0 then
                return UDim2.fromOffset(v2.X, v2.Y)
            end

            local v3 = 1 - v1 * (1 - a1.unfocusedSizeMultiplier)
            local v4 = v2.Y * v3
            local v5 = v2.X * v3
            v4 = math.floor(v4)
            v5 = math.floor(v5)

            return UDim2.fromOffset(v5, v4)
        end,
        v11
    )
    local v12 = {u15, imagePadding, itemSize, u18, u64_2, u73}
    v10 = React.useCallback(
        function(a1)
            -- Line: 179
            -- upvalues: u64_2 (val), u73 (val), itemSize (val), imagePadding (val)
            -- types: a1: number
            local v1, v2 = u64_2(a1)

            if v2 == 0 then
                return UDim2.fromScale(0.5, 0.5)
            end

            return UDim2.new(0.5, (itemSize.X / 2 - imagePadding - (u73(a1)).X.Offset / 2) * v2 * v1, 0.5, 0)
        end,
        v12
    )
    local Transparency = v5.Theme.Overlay.Transparency
    local v13 = {Transparency, u64_2}
    local u94 = React.useCallback(
        function(a1) -- Line: 200; upvalues: u64_2 (val), Transparency (val); types: a1: number
            local v1
            _, v1 = u64_2(a1)

            return 1 - (1 - Transparency) * v1
        end,
        v13
    )
    local v14 = {u94}
    local v15 = React.useCallback(
        function(a1) -- Line: 205; upvalues: UserGameSettings (upval), u94 (val)
            local absoluteXPosition = a1.absoluteXPosition
            local fadeOutBinding = a1.fadeOutBinding

            if UserGameSettings.ReducedMotion and fadeOutBinding then
                return 1
            end

            if fadeOutBinding then
                return (math.min(u94(absoluteXPosition), fadeOutBinding))
            end

            return u94(absoluteXPosition)
        end,
        v14
    )
    local useCallback_8 = React.useCallback
    local v16 = {u30, a1.onExpandCallback, a1.itemIndex}
    v13 = useCallback_8(
        function() -- Line: 219; upvalues: a1 (val), u31 (val), u30 (val)
            if a1.onExpandCallback then
                a1.onExpandCallback(a1.itemIndex)
            end

            u31(not u30)
        end,
        v16
    )
    local useCallback_9 = React.useCallback
    local v17 = {a1.onMuteCallback}
    v14 = useCallback_9(
        function() -- Line: 226; upvalues: a1 (val)
            if a1.onMuteCallback then
                a1.onMuteCallback()
            end
        end,
        v17
    )
    v16 = React.useCallback(
        function() -- Line: 232; upvalues: React (upval)
            return (React.createElement(
                "Frame",
                {Size = UDim2.fromScale(1, 1)}
            ))
        end,
        {}
    )
    v17 = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        a1.capture.type == CaptureType.Screenshot
    else
        a1.capture.CaptureType == Enum.CaptureType.Screenshot
    local v18 = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        a1.capture.type == CaptureType.Video
    else
        a1.capture.CaptureType == Enum.CaptureType.Video
    local u151 = FFlagCapturesCarouselMomentsButton

    if u151 then
        u151 = a1.isPlaybackPaused == true
    end

    local v19 = nil

    if FFlagCapturesCarouselMomentsButton and FFlagUseMediaPlayerInCarousel then
        local u158, u159 = React.useBinding(false)
        local u163 = React.useRef(false)
        v1 = {u7, u64_2, u158}
        v19 = React.useMemo(
            function() -- Line: 258; upvalues: React (upval), u158 (val), u7 (val), u64_2 (val)
                return (React.joinBindings({isHeld = u158, xPos = u7})):map(function(a1)
                    -- Line: 262
                    -- upvalues: u64_2 (upval)
                    -- types: a1: table
                    local v1

                    if a1.isHeld then
                        return false
                    end

                    _, v1 = u64_2(a1.xPos)

                    return v1 < 0.5
                end)
            end,
            v1
        )
        local useEffect_3 = React.useEffect
        v1 = {u151, a1.isSelected}

        useEffect_3(
            function() -- Line: 273; upvalues: u151 (val), u22 (val), u163 (val), u159 (val), a1 (val)
                if u151 then
                    local current = u22.current
                    local Playing = false

                    if current ~= nil then
                        Playing = current.Playing
                    end

                    u163.current = Playing
                    u159(true)

                    return
                end

                if u163.current or not a1.isSelected then
                    u163.current = false
                    u159(false)
                end
            end,
            v1
        )

        v1 = {u151}
        React.useEffect(
            function() -- Line: 285; upvalues: u22 (val), u151 (val), u159 (val)
                local current = u22.current

                if not u151 and current ~= nil then
                    local u10 = (current:GetPropertyChangedSignal("Playing")):Connect(function()
                        -- Line: 291
                        -- upvalues: current (val), u159 (upval)
                        if current.Playing then
                            u159(false)
                        end
                    end)
                    return function() -- Line: 297; upvalues: u10 (val)
                        u10:Disconnect()
                    end
                end
            end,
            v1
        )
    end

    local contentId = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        a1.capture.contentId
    else
        getContentFromObject(a1.capture)
    local capture = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        a1.capture.videoCapture
    else
        a1.capture
    local createElement = React.createElement
    local v20 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        [React.Change.AbsolutePosition] = v7,
    }
    v1 = {}
    v1.FullScreenOffset = React.createElement(
        "UIPadding",
        {PaddingTop = UDim.new(0, if not u30 then 0 else 16)}
    )
    local createElement_3 = React.createElement
    local v21 = {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5)}
    local v22 = if not u30 then u7:map(v10) else UDim2.fromScale(0.5, 0.5)
    v21.Position = v22

    if not u30 then
        v22 = u7:map(u73)
    else
        v2 = u15.X / u15.Y
        local v23 = u18.X / v2
        v22 = if not (v23 <= u18.Y) then
            UDim2.fromOffset(u18.Y * v2, u18.Y)
        else
            UDim2.fromOffset(u18.X, v23)
    end

    v21.Size = v22
    v22 = {}

    if not v17 then
        v2 = nil
    else
        local createElement_4 = React.createElement
        v3 = {
            BorderSizePixel = 0,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = v5.Theme.BackgroundContrast.Color,
            BackgroundTransparency = if not FFlagEnableCapturesGalleryRetrievalCoreScript then 1 else 0,
            Image = if not FFlagEnableCapturesGalleryRetrievalCoreScript then contentId else nil,
            ImageContent = if not FFlagEnableCapturesGalleryRetrievalCoreScript then nil else contentId,
            Position = UDim2.fromScale(0.5, 0.5),
            ScaleType = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                Enum.ScaleType.Crop
            else
                Enum.ScaleType.Fit,
        }
        v4 = if not a1.fadeOutBinding then
            UDim2.fromScale(1, 1)
        else
            a1.fadeOutBinding:map(getCapturesItemSize)
        v3.Size = v4
        v3.Visible = u15 ~= Vector2.new(0, 0)
        v2 = createElement_4("ImageLabel", v3)
    end

    v22.CaptureImage = v2

    if not v18 then
        v2 = nil
    elseif not FFlagUseMediaPlayerInCarousel then
        local createElement_6 = React.createElement
        v3 = {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1}
        v3.Playing = if not FFlagCapturesCarouselMomentsButton then
            u7:map(function(a1) -- Line: 382; upvalues: u64_2 (val)
                local v1
                _, v1 = u64_2(a1)

                return v1 < 0.5
            end)
        else
            if not u151 then
                u7:map(function(a1) -- Line: 382; upvalues: u64_2 (val)
                    local v1
                    _, v1 = u64_2(a1)

                    return v1 < 0.5
                end)
            else
                false
        v3.Position = UDim2.fromScale(0.5, 0.5)
        v3.Looped = true
        v4 = if not a1.fadeOutBinding then
            UDim2.fromScale(1, 1)
        else
            a1.fadeOutBinding:map(getCapturesItemSize)
        v3.Size = v4
        v3.Video = if FFlagUseRbxstorageInGallery then nil else a1.capture.contentId
        v3.VideoContent = if not FFlagUseRbxstorageInGallery then
            nil
        else
            getContentFromObject(a1.capture.videoCapture)
        v3.Volume = 0
        v3.ZIndex = 1
        v3[React.Event.Loaded] = v9
        v2 = createElement_6("VideoFrame", v3)
    else
        local createElement_5 = React.createElement
        v3 = {
            BorderSizePixel = 0,
            Looped = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = v5.Theme.BackgroundContrast.Color,
            BackgroundTransparency = if not FFlagEnableCapturesGalleryRetrievalCoreScript then 1 else 0,
            isOverlayDisabled = not a1.isSelected or a1.isDisabled,
        }
        v4 = false

        if u18.Y < u18.X then
            v4 = false

            if u15.X < u15.Y then
                v4 = not u30
            end
        end

        v3.isTimeHidden = v4
        v3.onExpandCallback = v13
        v3.onMuteCallback = v14
        v3.onLoaded = v9
        local isSelected = a1.isSelected
            and (v19
                or u7:map(function(a1) -- Line: 364; upvalues: u64_2 (val)
                    local v1
                    _, v1 = u64_2(a1)

                    return v1 < 0.5
                end))
        v3.Playing = isSelected
        v3.Position = UDim2.fromScale(0.5, 0.5)
        v3.renderOnFailed = v16
        v4 = if not a1.fadeOutBinding then
            UDim2.fromScale(1, 1)
        else
            a1.fadeOutBinding:map(getCapturesItemSize)
        v3.Size = v4
        v3.VideoContent = getContentFromObject(capture)
        v3.videoRef = u22
        v3.ZIndex = if not u30 then 1 else 5
        v2 = createElement_5(MediaPlayer, v3)
    end

    v22.CaptureVideo = v2
    local createElement_7 = React.createElement
    v3 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = v5.Theme.Overlay.Color,
        BackgroundTransparency = React.joinBindings({absoluteXPosition = u7, fadeOutBinding = a1.fadeOutBinding}):map(v15),
        Position = UDim2.fromScale(0.5, 0.5),
    }
    v4 = if not a1.fadeOutBinding then
        UDim2.fromScale(1, 1)
    else
        a1.fadeOutBinding:map(getCapturesItemSize)
    v3.Size = v4
    v22.Overlay = createElement_7("Frame", v3)
    v22.TransitionOverlay = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = v5.Theme.BackgroundContrast.Color,
            BackgroundTransparency = if not a1.transitionBinding then
                1
            else
                a1.transitionBinding:map(getDeleteTransitionTransparency),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
        }
    )
    v22.FullScreenBackground = if not FFlagUseMediaPlayerInCarousel or not u30 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 4,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = v5.Theme.BackgroundContrast.Color,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(u18.X, u18.Y),
            }
        )
    v1.CaptureContainer = createElement_3("Frame", v21, v22)

    return createElement("Frame", v20, v1)
end