-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.GlobalChatTooltip.GlobalChatTooltip
-- Decompile time: 18.54 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Foundation = require(Parent.Foundation)
local Coachmark = Foundation.Coachmark
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local FFlagExpChatUseUnifiedTooltipStore = require(Parent.ExpChatShared).Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local Localization = require(ExpChat.Localization)
local Config = require(ExpChat.Config)
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetGlobalChatTooltipStore = require(ExpChat.Stores.GetGlobalChatTooltipStore)
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)
local GetChannelTabsStore = if not FFlagExpChatUseChannelTabsStore then
    nil
else
    require(ExpChat.Stores.GetChannelTabsStore)
local useChatTooltipLifecycle = require(script.Parent.Parent.useChatTooltipLifecycle)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local MinTabWidth = Config.ChannelTabsSettings.MinTabWidth
local DropdownIconContainerWidth = Config.ChannelTabsSettings.DropdownIconContainerWidth

local function useGlobalTabIndex()
    -- Line: 47
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), React (val), Signals (val), GetChannelTabsStore (val)
    -- upvalues: SignalsReact (val), useSelector (val)
    if FFlagExpChatUseChannelTabsStore then
        return SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 49; upvalues: Signals (upval), GetChannelTabsStore (upval)
                    return Signals.createComputed(function(a1) -- Line: 50; upvalues: GetChannelTabsStore (upval)
                        local RBXGlobal = GetChannelTabsStore(false).getChannelTabsState(a1).allChannelTabs.RBXGlobal

                        if RBXGlobal then
                            return RBXGlobal.tabIndex
                        end

                        return 2
                    end)
                end,
                {}
            ))
        )
    end

    return useSelector(function(a1) -- Line: 58
        local ChannelTabs = a1.ChannelTabs and a1.ChannelTabs.allChannelTabs
        local RBXGlobal = ChannelTabs and ChannelTabs.RBXGlobal

        if RBXGlobal then
            return RBXGlobal.TabIndex
        end

        return 2
    end)
end

local function useTabCount()
    -- Line: 65
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), React (val), Signals (val), GetChannelTabsStore (val)
    -- upvalues: SignalsReact (val), useSelector (val)
    if FFlagExpChatUseChannelTabsStore then
        return SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 67; upvalues: Signals (upval), GetChannelTabsStore (upval)
                    return Signals.createComputed(function(a1) -- Line: 68; upvalues: GetChannelTabsStore (upval)
                        local v1 = 0

                        for i in GetChannelTabsStore(false).getChannelTabsState(a1).allChannelTabs do
                            v1 = v1 + 1
                        end

                        return v1
                    end)
                end,
                {}
            ))
        )
    end

    return useSelector(function(a1) -- Line: 79
        local ChannelTabs = a1.ChannelTabs and a1.ChannelTabs.allChannelTabs

        if ChannelTabs == nil then
            return 0
        end

        local v1 = 0

        for i in ChannelTabs do
            v1 = v1 + 1
        end

        return v1
    end)
end

local function GlobalChatTooltipNew(a1)
    -- Line: 94
    -- upvalues: GetChatTooltipStore (val), SignalsReact (val), useTabCount (val), React (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), useGlobalTabIndex (val), MinTabWidth (val)
    -- upvalues: DropdownIconContainerWidth (val), useSelector (val), useChatTooltipLifecycle (val), Localization (val)
    -- upvalues: Coachmark (val), PopoverSide (val), PopoverAlign (val), Config (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = SignalsReact.useSignalState((GetChatTooltipStore(false)).getShouldShow("GlobalChatTooltip"))
    local v5 = useTabCount()
    local v6, u16 = React.useState(0)
    local v7 = if not FFlagExpChatGlobalTabDefault then 2 else useGlobalTabIndex()
    local v8 = false

    if v6 > 0 then
        v8 = v6 < v5 * MinTabWidth
    end

    if v5 < v7 then
        v2 = 1
    elseif v8 then
        v3 = v6 - DropdownIconContainerWidth
        v1 = math.floor(v3 / MinTabWidth)
        v2 = if not (v7 <= v1) then 1 else v7 * v3 / (v1 * v6)
    else
        v2 = v7 / v5
    end

    v3 = useSelector(function(a1) -- Line: 137
        local ChatLayout = a1.ChatLayout and a1.ChatLayout.Alignment
        local v1 = false

        if ChatLayout ~= nil then
            v1 = false

            if ChatLayout.AnchorPoint.X == 0 then
                v1 = ChatLayout.AnchorPoint.Y == 0
            end
        end

        return v1
    end)
    v1 = useChatTooltipLifecycle({tooltipKey = "GlobalChatTooltip", targetTextChannel = a1.targetTextChannel})
    local v9 = Localization.useLocalization({
        headerText = "CoreScripts.TextChat.Tooltip.Global.Header",
        bodyText = "CoreScripts.TextChat.Tooltip.Global.Body",
    })

    if a1.visible and v4 and v3 then
        local function onAnchorChanged(a1) -- Line: 156; upvalues: u16 (val)
            local Parent = a1.Parent

            if Parent and Parent:IsA("GuiObject") then
                u16(Parent.AbsoluteSize.X)
            end
        end

        return React.createElement(
            Coachmark,
            {
                title = v9.headerText,
                text = v9.bodyText,
                isOpen = v1.isActive,
                onClose = v1.onDismiss,
                side = PopoverSide.Right,
                align = PopoverAlign.Start,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(v2, -13, 0, -48),
                onAbsoluteSizeChanged = onAnchorChanged,
                onAbsolutePositionChanged = onAnchorChanged,
            },
            {
                AnchorSizer = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 1, 0, Config.ChannelTabsSettings.HorizontalBarHeight),
                    }
                ),
            }
        )
    end

    return nil
end

local function GlobalChatTooltipLegacy(a1)
    -- Line: 194
    -- upvalues: GetGlobalChatTooltipStore (val), GetTransparencyStore (val), SignalsReact (val), useTabCount (val)
    -- upvalues: React (val), FFlagExpChatGlobalTabDefault (val), useGlobalTabIndex (val), MinTabWidth (val)
    -- upvalues: DropdownIconContainerWidth (val), useSelector (val), isUserChatEnabled (val), Config (val)
    -- upvalues: Localization (val), Coachmark (val), PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1, v2
    local u3 = GetGlobalChatTooltipStore(false)
    local v3 = GetTransparencyStore(false)
    local u10 = SignalsReact.useSignalState(u3.getShouldShowGlobalChatTooltip)
    local u14 = SignalsReact.useSignalState(u3.getIsScreenWideEnough)
    local getIsFocused = v3.getIsFocused or v3.getIsTextBoxFocused
    local u21 = SignalsReact.useSignalState(v3.getLastActivity)
    local u26 = SignalsReact.useSignalState(getIsFocused)
    local v4 = useTabCount()
    local v5, u33 = React.useState(0)
    local v6 = if not FFlagExpChatGlobalTabDefault then 2 else useGlobalTabIndex()
    local v7 = false

    if v5 > 0 then
        v7 = v5 < v4 * MinTabWidth
    end

    if v4 < v6 then
        v1 = 1
    elseif v7 then
        v2 = v5 - DropdownIconContainerWidth
        local v8 = math.floor(v2 / MinTabWidth)
        v1 = if not (v6 <= v8) then 1 else v6 * v2 / (v8 * v5)
    else
        v1 = v6 / v4
    end

    v2 = useSelector(function(a1) -- Line: 243
        local ChatLayout = a1.ChatLayout and a1.ChatLayout.Alignment
        local v1 = false

        if ChatLayout ~= nil then
            v1 = false

            if ChatLayout.AnchorPoint.X == 0 then
                v1 = ChatLayout.AnchorPoint.Y == 0
            end
        end

        return v1
    end)
    local u75 = true

    if a1.chatStatus ~= nil then
        u75 = isUserChatEnabled(a1.chatStatus)
    end

    local u79, u80 = React.useState(true)
    local u84, u85 = React.useState(false)
    local u89 = React.useRef(false)
    local u93 = React.useRef(0)
    local u98 = React.useRef(a1.targetTextChannel)
    local useCallback = React.useCallback
    local v9 = {u3.setIsGlobalChatTooltipDismissed, u3.reportImpression}
    local u110 = useCallback(
        function() -- Line: 257; upvalues: u89 (val), u3 (val)
            if not u89.current then
                u89.current = true
                u3.reportImpression()
            end

            u3.setIsGlobalChatTooltipDismissed(true)
        end,
        v9
    )
    local useEffect = React.useEffect
    local v10 = {a1.visible}

    useEffect(
        function() -- Line: 265; upvalues: u3 (val), a1 (val)
            u3.setIsChatWindowOpen(a1.visible)
            return function() -- Line: 267; upvalues: u3 (upval)
                u3.setIsChatWindowOpen(false)
            end
        end,
        v10
    )

    v10 = {u21, u26}
    React.useEffect(
        function() -- Line: 272; upvalues: u26 (val), u80 (val), Config (upval), u21 (val)
            if u26 then
                u80(true)
                return nil
            end

            local v1 = Config.ChatWindowBackgroundFadeOutTime - (os.clock() - u21)

            if v1 <= 0 then
                u80(false)
                return nil
            end

            u80(true)

            local u23 = task.delay(
                v1,
                function() -- Line: 286; upvalues: u80 (upval)
                    u80(false)
                end
            )

            return function() -- Line: 289; upvalues: u23 (val)
                task.cancel(u23)
            end
        end,
        v10
    )

    v10 = {u79, u14, u84, u10, u75}
    React.useEffect(
        function() -- Line: 295; upvalues: u79 (val), u14 (val), u84 (val), u10 (val), u75 (val), u93 (val), u85 (val)
            if u79 and u14 and not u84 and u10 and u75 then
                local u7 = os.clock()
                local u17 = task.delay(
                    math.max(0, 10 - u93.current),
                    function() -- Line: 302; upvalues: u85 (upval)
                        u85(true)
                    end
                )

                return function() -- Line: 305; upvalues: u93 (upval), u7 (val), u17 (val)
                    local v1 = u93
                    v1.current = v1.current + (os.clock() - u7)

                    task.cancel(u17)
                end
            end

            return nil
        end,
        v10
    )

    v10 = {u84, u110}
    React.useEffect(
        function() -- Line: 312; upvalues: u84 (val), u110 (val)
            if not u84 then
                return nil
            end

            local u5 = task.delay(
                1,
                function() -- Line: 316; upvalues: u110 (upval)
                    u110()
                end
            )

            return function() -- Line: 319; upvalues: u5 (val)
                task.cancel(u5)
            end
        end,
        v10
    )

    local useEffect_5 = React.useEffect
    v10 = {a1.targetTextChannel, u10, u75, u84}

    useEffect_5(
        function() -- Line: 325; upvalues: u98 (val), a1 (val), u10 (val), u75 (val), u84 (val), u85 (val)
            local current = u98.current
            u98.current = a1.targetTextChannel

            if current and current ~= a1.targetTextChannel and u10 and u75 and not u84 then
                u85(true)
            end
        end,
        v10
    )

    local v11 = Localization.useLocalization({
        headerText = "CoreScripts.TextChat.Tooltip.Global.Header",
        bodyText = "CoreScripts.TextChat.Tooltip.Global.Body",
    })

    if a1.visible and u10 and v2 then
        local function onAnchorChanged(a1) -- Line: 346; upvalues: u33 (val)
            local Parent = a1.Parent

            if Parent and Parent:IsA("GuiObject") then
                u33(Parent.AbsoluteSize.X)
            end
        end

        return React.createElement(
            Coachmark,
            {
                title = v11.headerText,
                text = v11.bodyText,
                isOpen = u79 and u14 and not u84,
                onClose = u110,
                side = PopoverSide.Right,
                align = PopoverAlign.Start,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(v1, -13, 0, -48),
                onAbsoluteSizeChanged = onAnchorChanged,
                onAbsolutePositionChanged = onAnchorChanged,
            },
            {
                AnchorSizer = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 1, 0, Config.ChannelTabsSettings.HorizontalBarHeight),
                    }
                ),
            }
        )
    end

    return nil
end

return function(a1)
    -- Line: 382
    -- upvalues: FFlagExpChatUseUnifiedTooltipStore (val), GlobalChatTooltipNew (val), GlobalChatTooltipLegacy (val)
    -- types: a1: table
    if FFlagExpChatUseUnifiedTooltipStore then
        return GlobalChatTooltipNew(a1)
    end

    return GlobalChatTooltipLegacy(a1)
end