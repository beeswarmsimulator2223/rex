-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiFullBleedHero
-- Decompile time: 21.09 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getTestId = require(Parent.RoactUtils).getTestId
local Responsive = require(Parent.Responsive)

require(Parent.SduiCoreSystem)

local VideoUtils = require(Parent.VideoUtils)
local FFlagLuaAppSduiFullBleedHeroThemeBackground = require(Parent.SharedFlags).FFlagLuaAppSduiFullBleedHeroThemeBackground
local ThemeBackground = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
    nil
else
    require(Parent.ThemeBackground)
local SduiGameVideoThumbnail = require(ServerDrivenUi.Content.SduiGameVideoThumbnail)
local getSduiFullBleedHeroFades = require(ServerDrivenUi.Content.getSduiFullBleedHeroFades)
local GetInputModeStore = Responsive.GetInputModeStore
local useTokens = Foundation.Hooks.useTokens
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason

local function getMediaHeight(a1) -- Line: 71; types: a1: number
    return (math.ceil(a1 / 1.7777777777777777))
end

return function(a1)
    -- Line: 75
    -- upvalues: useTokens (val), React (val), VideoEndReason (val), GetInputModeStore (val), Responsive (val)
    -- upvalues: FFlagLuaAppSduiFullBleedHeroThemeBackground (val), ThemeBackground (val)
    -- upvalues: getSduiFullBleedHeroFades (val), SduiGameVideoThumbnail (val), getTestId (val)
    -- types: a1: table
    local v1 = useTokens()
    local u4 = a1.universeId or ""
    local v2 = a1.placeId or ""
    local u10 = React.useRef(nil)
    local u14, u15 = React.useBinding({
        heroWidth = 0,
        heroHeight = 0,
        leftBleed = 0,
        rightBleed = 0,
        topBleed = 0,
    })
    local v3, u20 = React.useState(false)
    local v4, u25 = React.useState(false)
    local useCallback = React.useCallback
    local v5 = {u15, a1.verticalScrollingFrameRef}
    local u32 = useCallback(
        function() -- Line: 89; upvalues: u10 (val), a1 (val), u15 (val)
            local current = u10.current

            if current == nil then
                return
            end

            local current_2 = if not a1.verticalScrollingFrameRef then
                nil
            else
                a1.verticalScrollingFrameRef.current
            local v1 = {
                leftBleed = 0,
                rightBleed = 0,
                topBleed = 0,
                heroWidth = current.AbsoluteSize.X,
                heroHeight = current.AbsoluteSize.Y,
            }

            if current_2 then
                local AbsolutePosition = current.AbsolutePosition
                local AbsolutePosition_2 = current_2.AbsolutePosition
                local X_2 = current_2.AbsoluteWindowSize.X
                local v2 = AbsolutePosition.Y - AbsolutePosition_2.Y
                    + current_2.CanvasPosition.Y
                v1.leftBleed = math.max(0, AbsolutePosition.X - AbsolutePosition_2.X)
                v1.rightBleed = math.max(0, AbsolutePosition_2.X + X_2 - (AbsolutePosition.X + current.AbsoluteSize.X))
                v1.topBleed = math.max(0, v2)
            end

            u15(v1)
        end,
        v5
    )
    local useEffect = React.useEffect
    local v6 = {u32, a1.verticalScrollingFrameRef}

    useEffect(
        function() -- Line: 116; upvalues: u32 (val), a1 (val)
            local current
            u32()

            if (if not a1.verticalScrollingFrameRef then
                nil
            else
                a1.verticalScrollingFrameRef.current)
                == nil then
                return nil
            end

            local u17 = (current:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(u32)

            return function() -- Line: 123; upvalues: u17 (val)
                u17:Disconnect()
            end
        end,
        v6
    )

    local onActivated = a1.onActivated
    local useCallback_2 = React.useCallback
    local v7 = {onActivated, a1.sduiContext, u4}
    v5 = useCallback_2(
        function() -- Line: 129; upvalues: a1 (val), VideoEndReason (upval), u4 (val), onActivated (val)
            local videoPlaybackContext = a1.sduiContext.videoPlaybackContext

            if videoPlaybackContext then
                videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, u4, nil)
            end

            if onActivated then
                onActivated()
            end
        end,
        v7
    )
    v6 = React.useCallback(
        function() -- Line: 139; upvalues: GetInputModeStore (upval), Responsive (upval), u20 (val)
            if (GetInputModeStore(false).getPreferredInputType(false)) == Responsive.Input.Pointer then
                u20(true)
            end
        end,
        {}
    )
    v7 = React.useCallback(
        function() -- Line: 144; upvalues: u20 (val)
            u20(false)
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 148; upvalues: u25 (val)
            u25(true)
        end,
        {}
    )
    local v9 = React.useCallback(
        function() -- Line: 151; upvalues: u25 (val)
            u25(false)
        end,
        {}
    )
    local Color3 = v1.Color.Surface.Surface_0.Color3
    local v10 = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
        nil
    else
        ThemeBackground.useThemeBackground() ~= nil
    local useMemo = React.useMemo
    local v11 = {
        a1.bottomFadeEasingExponent,
        a1.cornerScrimEasingExponent,
        if not FFlagLuaAppSduiFullBleedHeroThemeBackground then nil else a1.themeFadeEasingExponent,
    }
    local v12 = useMemo(
        function()
            -- Line: 160
            -- upvalues: getSduiFullBleedHeroFades (upval), a1 (val)
            -- upvalues: FFlagLuaAppSduiFullBleedHeroThemeBackground (upval)
            return getSduiFullBleedHeroFades(a1.bottomFadeEasingExponent, a1.cornerScrimEasingExponent, if not FFlagLuaAppSduiFullBleedHeroThemeBackground then nil else a1.themeFadeEasingExponent)
        end,
        v11
    )
    local u100 = a1.backgroundBottomBleed or 0
    v11 = a1.bottomFadeHeight or 0
    local u110 = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
        nil
    else
        v10 and a1.themeFadeHeight or 0
    local v13 = {u14, u100, if not FFlagLuaAppSduiFullBleedHeroThemeBackground then nil else u110}
    local v14 = React.useMemo(
        function()
            -- Line: 179
            -- upvalues: u14 (val), u100 (val), FFlagLuaAppSduiFullBleedHeroThemeBackground (upval), u110 (val)
            local v1 = {
                fadePosition = u14:map(function(a1) -- Line: 183; upvalues: u100 (upval); types: a1: table
                    return UDim2.new(0, 0, 1, -math.max(a1.heroHeight + a1.topBleed + u100 - (math.ceil((math.ceil(a1.heroWidth + a1.leftBleed + a1.rightBleed)) / 1.7777777777777777)), 0))
                end),
                mediaSize = u14:map(function(a1) -- Line: 188; types: a1: table
                    local v1 = math.ceil(a1.heroWidth + a1.leftBleed + a1.rightBleed)
                    return UDim2.fromOffset(v1, (math.ceil(v1 / 1.7777777777777777)))
                end),
                backgroundPosition = u14:map(function(a1) -- Line: 192; types: a1: table
                    return UDim2.fromOffset(-a1.leftBleed, -a1.topBleed)
                end),
                backgroundSize = u14:map(function(a1) -- Line: 195; upvalues: u100 (upval); types: a1: table
                    return UDim2.new(1, a1.leftBleed + a1.rightBleed, 1, a1.topBleed + u100)
                end),
            }
            v1.themeFadePosition = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
                nil
            else
                if u110 == nil then
                    nil
                else
                    if not (u110 > 0) then
                        nil
                    else
                        u14:map(function(a1) -- Line: 201; upvalues: u100 (upval); types: a1: table
                            return UDim2.new(0, -a1.leftBleed, 1, u100)
                        end)
            v1.themeFadeSize = if not FFlagLuaAppSduiFullBleedHeroThemeBackground then
                nil
            else
                if u110 == nil then
                    nil
                else
                    if not (u110 > 0) then
                        nil
                    else
                        u14:map(function(a1) -- Line: 208; upvalues: u110 (upval); types: a1: table
                            return UDim2.new(1, a1.leftBleed + a1.rightBleed, 0, u110)
                        end)

            return v1
        end,
        v13
    )
    local v15 = if a1.backgroundImage == nil or a1.backgroundImage == "" then
        nil
    else
        React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Size = v14.mediaSize,
                Image = a1.backgroundImage,
                ScaleType = Enum.ScaleType.Crop,
            }
        )
    v13 = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 1,
            BackgroundColor3 = Color3,
            Position = v14.backgroundPosition,
            Size = v14.backgroundSize,
        },
        {
            Image = v15,
            MediaCover = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = v14.mediaSize,
                },
                {
                    Media = React.createElement(
                        SduiGameVideoThumbnail,
                        {
                            cornerRadius = 0,
                            sduiContext = a1.sduiContext,
                            analyticsContext = a1.analyticsContext,
                            videoPlayer = a1.videoPlayer,
                            universeId = u4,
                            placeId = v2,
                            isHovered = v3,
                            isSelected = v4,
                            playbackCandidateRef = u10,
                            isUserIntentModeAutoplayCandidate = a1.isUserIntentModeAutoplayCandidate ~= false,
                        }
                    ),
                }
            ),
            CornerScrim = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = Color3,
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = a1.cornerScrimRotation or -70,
                            Transparency = v12.cornerScrimTransparency,
                        }
                    ),
                }
            ),
            BottomFade = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    ZIndex = 4,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = v14.fadePosition,
                    Size = UDim2.new(1, 0, 0, v11),
                    BackgroundColor3 = Color3,
                },
                {
                    Gradient = React.createElement(
                        "UIGradient",
                        {Rotation = 90, Transparency = v12.bottomFadeTransparency}
                    ),
                }
            ),
        }
    )
    local createElement_9 = React.createElement
    local v16 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        ref = u10,
        [React.Change.AbsoluteSize] = u32,
        [React.Event.MouseEnter] = v6,
        [React.Event.MouseLeave] = v7,
    }
    v16[React.Tag] = (getTestId(a1.testId or "sdui-full-bleed-hero"))
    local v17 = {Background = v13}
    v17.ThemeFade = if not FFlagLuaAppSduiFullBleedHeroThemeBackground
        or u110 == nil or not (u110 > 0) or not v12.themeFadeTransparency then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 1,
                Position = v14.themeFadePosition,
                Size = v14.themeFadeSize,
                BackgroundColor3 = Color3,
            },
            {
                Gradient = React.createElement(
                    "UIGradient",
                    {Rotation = 90, Transparency = v12.themeFadeTransparency}
                ),
            }
        )
    v17.TapTarget = React.createElement(
        "TextButton",
        {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Selectable = true,
            SelectionImageObject = a1.sduiContext.dependencies.cursors.tileCursor,
            ZIndex = 2,
            [React.Event.Activated] = v5,
            [React.Event.SelectionGained] = v8,
            [React.Event.SelectionLost] = v9,
        }
    )
    v17.Content = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {ContentComponent = a1.contentComponent}
    )

    return createElement_9("Frame", v16, v17)
end