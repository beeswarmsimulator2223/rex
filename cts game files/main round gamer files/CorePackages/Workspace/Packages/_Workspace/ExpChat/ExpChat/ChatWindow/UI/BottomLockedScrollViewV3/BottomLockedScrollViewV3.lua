-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.BottomLockedScrollViewV3.BottomLockedScrollViewV3
-- Decompile time: 18.00 ms

local UserInputService = game:GetService("UserInputService")
local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.Signals)

local Config = require(ExpChat.Config)
local advanceHistoryScroll = require(script.Parent.advanceHistoryScroll)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local debounce = require(ExpChat.ChatWindow.Helpers.debounce)
local getFFlagExpChatSendWindowScrollEvent = require(ExpChat.Flags.getFFlagExpChatSendWindowScrollEvent)
local v1 = game:DefineFastInt("ExpChatWindowScrollV3Debounce", 0)
local FFlagExpChatLimitScrollingV2Window = require(ExpChat.Flags.FFlagExpChatLimitScrollingV2Window)
local FFlagExpChatScrollbarInset = require(ExpChat.Flags.FFlagExpChatScrollbarInset)
local FFlagExpChatRenderHistoricalMessages = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local FFlagExpChatPerfTrackerTabName = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName

require(Parent.SocialLuaAnalytics)

local u85 = game:DefineFastInt("ExpChatScrollLockThreshold", 90) / 100

local function isScrollbarNearBottom(a1) -- Line: 51; upvalues: u85 (val); types: a1: userdata
    local AbsoluteWindowSize = a1.AbsoluteWindowSize
    local CanvasPosition = a1.CanvasPosition
    local AbsoluteCanvasSize = a1.AbsoluteCanvasSize
    local v1 = CanvasPosition.Y / (AbsoluteCanvasSize - AbsoluteWindowSize).Y

    if AbsoluteCanvasSize.Y <= AbsoluteWindowSize.Y then
        return true
    end

    return u85 <= v1
end

local function isMouseMovementOrTouch(a1) -- Line: 66
    local v1 = true

    if a1 ~= Enum.PreferredInput.KeyboardAndMouse then
        v1 = a1 == Enum.PreferredInput.Touch
    end

    return v1
end

local u91 = debounce(
    function() -- Line: 70; upvalues: TextChatService (val)
        TextChatService:SendExpChatWindowScroll()
    end,
    v1
)

return React.memo(function(a1)
    -- Line: 77
    -- upvalues: useStyle (val), React (val), SignalsReact (val), UserInputService (val), ExpChatPerfTracker (val)
    -- upvalues: FFlagExpChatPerfTrackerTabName (val), u85 (val), getFFlagExpChatSendWindowScrollEvent (val), u91 (val)
    -- upvalues: FFlagExpChatRenderHistoricalMessages (val), advanceHistoryScroll (val), Config (val)
    -- upvalues: FFlagExpChatScrollbarInset (val), FFlagExpChatLimitScrollingV2Window (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    local u7 = React.useRef(nil)
    local u10 = a1.scrollToTopOnReset == true
    local u15 = React.useRef(not u10)
    local u19 = React.useRef(nil)
    local u23 = React.useRef(false)
    local u27 = React.useRef(nil)
    local v1, u32 = React.useBinding(false)
    local u36 = React.useRef(false)
    local u40 = React.useRef({historicalCount = 0})
    local v2 = SignalsReact.useSignalState(a1.messageComponentsSignal)
    local useCallback = React.useCallback
    local v3 = {UserInputService.PreferredInput}
    local v4 = useCallback(
        function() -- Line: 93; upvalues: UserInputService (upval), u32 (val), u36 (val)
            local PreferredInput = UserInputService.PreferredInput
            local v1 = true

            if PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse then
                v1 = PreferredInput == Enum.PreferredInput.Touch
            end

            if v1 then
                u32(true)
            end

            if PreferredInput == Enum.PreferredInput.Touch then
                u36.current = true
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {UserInputService.PreferredInput}
    local v6 = useCallback_2(
        function()
            -- Line: 104
            -- upvalues: UserInputService (upval), u32 (val), u36 (val), u27 (val), u19 (val), u7 (val), u23 (val)
            local PreferredInput = UserInputService.PreferredInput
            local v1 = true

            if PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse then
                v1 = PreferredInput == Enum.PreferredInput.Touch
            end

            if v1 then
                u32(false)
            end

            if PreferredInput == Enum.PreferredInput.Touch then
                u36.current = false

                if u27.current ~= nil and u27.current == u19.current and u7.current then
                    u7.current.CanvasPosition = Vector2.new(0, 0)
                    u23.current = true
                    u27.current = nil
                end
            end
        end,
        v5
    )
    local u64 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 127; upvalues: u64 (val)
            return function() -- Line: 128; upvalues: u64 (upval)
                if u64.current then
                    u64.current.cleanup()
                end
            end
        end,
        {}
    )

    local u73 = React.useRef(a1.selectedChannelName)
    u73.current = a1.selectedChannelName
    local useCallback_3 = React.useCallback
    local v7 = {a1.onCanvasPositionChanged}
    local v8 = useCallback_3(
        function(a1_2)
            -- Line: 138
            -- upvalues: u64 (val), u73 (val), ExpChatPerfTracker (upval), FFlagExpChatPerfTrackerTabName (upval)
            -- upvalues: u15 (val), u85 (upval), getFFlagExpChatSendWindowScrollEvent (upval), u91 (upval), a1 (val)
            local v1

            if u64.current == nil then
                local current = u73.current
                v1 = if not FFlagExpChatPerfTrackerTabName or not current then nil else {tabName = current}
                u64.current = ExpChatPerfTracker.startChatWindowScrollInterval(
                    ExpChatPerfTracker.Events.ChatWindowScrollInterval,
                    a1_2,
                    {},
                    v1
                )
            end

            if u64.current then
                u64.current.onScrollTick()
            end

            local AbsoluteWindowSize = a1_2.AbsoluteWindowSize
            local CanvasPosition = a1_2.CanvasPosition
            local AbsoluteCanvasSize = a1_2.AbsoluteCanvasSize
            v1 = CanvasPosition.Y / (AbsoluteCanvasSize - AbsoluteWindowSize).Y
            u15.current = if not (AbsoluteCanvasSize.Y <= AbsoluteWindowSize.Y) then
                u85 <= v1
            else
                true

            if getFFlagExpChatSendWindowScrollEvent() and not u15.current then
                u91()
            end

            if a1.onCanvasPositionChanged then
                a1.onCanvasPositionChanged(a1_2.CanvasPosition, (math.max(a1_2.AbsoluteCanvasSize.Y - a1_2.AbsoluteWindowSize.Y, 0)))
            end
        end,
        v7
    )
    local v9 = React.useCallback(
        function(a1) -- Line: 161; upvalues: u15 (val), u36 (val); types: a1: userdata
            if u15.current and not u36.current then
                a1.CanvasPosition = Vector2.new(0, 9007199254740992)
            end
        end,
        {}
    )
    local scrollResetKey = a1.scrollResetKey
    local useEffect_2 = React.useEffect
    local v10 = {scrollResetKey, a1.isChannelBarVisible, u10}

    useEffect_2(
        function()
            -- Line: 171
            -- upvalues: u19 (val), scrollResetKey (val), u23 (val), u27 (val), u10 (val), a1 (val), u15 (val)
            -- upvalues: u36 (val), u7 (val)
            if u19.current ~= scrollResetKey then
                u19.current = scrollResetKey
                u23.current = false
                u27.current = nil
            end

            local v1 = scrollResetKey and u10 and not u23.current
            local isChannelBarVisible = scrollResetKey
                and a1.isChannelBarVisible and not u10 and not u23.current

            if not v1 then
                if isChannelBarVisible then
                    u15.current = true

                    if not u36.current and u7.current then
                        u7.current.CanvasPosition = Vector2.new(0, 9007199254740992)
                    end
                end

                return
            end

            u15.current = false

            if not u36.current and u7.current then
                u7.current.CanvasPosition = Vector2.new(0, 0)
                u23.current = true
                u27.current = nil

                return
            end

            u27.current = scrollResetKey
        end,
        v10
    )

    local useEffect_3 = React.useEffect
    v10 = {
        u15.current,
        u36.current,
        u7.current,
        scrollResetKey,
        a1.historicalMessageCountSignal,
    }

    useEffect_3(
        function()
            -- Line: 201
            -- upvalues: u7 (val), a1 (val), FFlagExpChatRenderHistoricalMessages (upval), advanceHistoryScroll (upval)
            -- upvalues: u40 (val), u15 (val), u36 (val)
            local current = u7.current

            if not current then
                return
            end

            local historicalMessageCountSignal = a1.historicalMessageCountSignal
            local u11 = (current:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(function()
                -- Line: 211
                -- upvalues: FFlagExpChatRenderHistoricalMessages (upval), historicalMessageCountSignal (val)
                -- upvalues: advanceHistoryScroll (upval), u40 (upval), current (val), u15 (upval), u36 (upval)
                -- upvalues: u7 (upval)
                if FFlagExpChatRenderHistoricalMessages and historicalMessageCountSignal then
                    local v1 = advanceHistoryScroll(u40.current, current.AbsoluteCanvasSize.Y, historicalMessageCountSignal(false))

                    if v1 > 0 and not u15.current and not u36.current then
                        current.CanvasPosition = current.CanvasPosition + Vector2.new(0, v1)
                    end
                end

                if u15.current and not u36.current and u7.current then
                    u7.current.CanvasPosition = Vector2.new(0, 9007199254740992)
                end
            end)

            return function() -- Line: 231; upvalues: u11 (val)
                u11:Disconnect()
            end
        end,
        v10
    )

    local v11 = if type(a1.contentTopPadding) ~= "number" then
        if a1.contentTopPadding == nil then
            nil
        else
            a1.contentTopPadding:map(function(a1) -- Line: 245; types: a1: number
                return UDim.new(0, a1)
            end)
    else
        UDim.new(0, a1.contentTopPadding)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = a1.Size,
            [React.Event.InputBegan] = v4,
            [React.Event.InputEnded] = v6,
        },
        {
            padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 0),
                    PaddingBottom = UDim.new(0, 0),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                }
            ),
            scrollView = React.createElement(
                "ScrollingFrame",
                {
                    ref = u7,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    ScrollBarImageColor3 = Theme.UIEmphasis.Color,
                    ScrollBarImageTransparency = v1:map(function(a1) -- Line: 269
                        if a1 then
                            return 0
                        end

                        return 1
                    end),
                    ScrollBarThickness = Config.ChatWindowScrollBarThickness,
                    VerticalScrollBarInset = if not FFlagExpChatScrollbarInset then nil else Enum.ScrollBarInset.Always,
                    ScrollingDirection = if not FFlagExpChatLimitScrollingV2Window then nil else Enum.ScrollingDirection.Y,
                    Selectable = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    CanvasSize = UDim2.new(),
                    [React.Change.CanvasPosition] = v8,
                    [React.Change.AbsoluteWindowSize] = v9,
                },
                {
                    contentPadding = if v11 == nil then nil else React.createElement(
                        "UIPadding",
                        {PaddingTop = v11}
                    ),
                    messages = React.createElement(React.Fragment, nil, v2),
                }
            ),
        }
    )
end)