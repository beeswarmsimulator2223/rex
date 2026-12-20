-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ShortcutNav.ShortcutNavReceiver
-- Decompile time: 14.68 ms

local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)

require(Parent.ExpChatShared)

local chatTabNavigationSignal = require(Parent.ChatUIPrimitives).chatTabNavigationSignal
local Config = require(ExpChat.Config)
local FocusChatHotKeyActivated = require(ExpChat.Actions.FocusChatHotKeyActivated)
local getTabShortcutBehavior = require(script.Parent.getTabShortcutBehavior)
local chatFocusRequestSignal = require(script.Parent.chatFocusRequestSignal)
local FocusNavigationExperiment = require(script.Parent.FocusNavigationExperiment)
local FFlagExpChatGenericChatFocus = require(ExpChat.Flags.FFlagExpChatGenericChatFocus)
local useSelectedTabType = require(ExpChat.useSelectedTabType)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local GetFocusNavigationStore = require(ExpChat.Stores.GetFocusNavigationStore)
local getAdjacentTabName = require(ExpChat.TabNavigation.getAdjacentTabName)
local selectTabByType = require(ExpChat.TabNavigation.selectTabByType)
local shouldNavigateTabs = require(ExpChat.TabNavigation.shouldNavigateTabs)
local logStickyTabsExposure = require(ExpChat.StickyTabs.logStickyTabsExposure)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local FFlagExpChatTabShortcutNav = SharedFlags.FFlagExpChatTabShortcutNav
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposure = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)

local function getActiveTabState(a1)
    -- Line: 59
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    if FFlagExpChatUseChannelTabsStore then
        local v1 = GetChannelTabsStore(false).getChannelTabsState(false)
        return v1.selectedTabName, v1.allChannelTabs
    end

    local ChannelTabs = a1:getState().ChannelTabs

    if ChannelTabs ~= nil and ChannelTabs.allChannelTabs ~= nil then
        local v2
        local v3 = {}

        for i, j in ChannelTabs.allChannelTabs do
            v2 = {name = i, tabIndex = j.TabIndex, type = j.Type}
            v3[i] = v2
        end

        return ChannelTabs.selectedTabName, v3
    end

    return nil, {}
end

local Tab = Enum.KeyCode.Tab
local u103 = {[Enum.KeyCode.ButtonR1] = 1, [Enum.KeyCode.ButtonL1] = -1}
local Value = Enum.ContextActionPriority.High.Value

local function selectIsChatHotkeyEnabled(a1) -- Line: 93
    return a1.ChatVisibility.isChatHotkeyEnabled.value
end

local function selectDevDefinedFocusKeyCode(a1) -- Line: 97
    return a1.ChatLayout.ChatInputBarSettings.KeyboardKeyCode
end

return function(a1)
    -- Line: 108
    -- upvalues: ContextActionService (val), useSelector (val), selectIsChatHotkeyEnabled (val)
    -- upvalues: useSelectedTabType (val), selectDevDefinedFocusKeyCode (val), useDispatch (val), useStore (val)
    -- upvalues: FocusNavigationExperiment (val), React (val), Config (val), getTabShortcutBehavior (val)
    -- upvalues: FocusChatHotKeyActivated (val), FFlagExpChatGenericChatFocus (val), chatFocusRequestSignal (val)
    -- upvalues: FFlagExpChatTabShortcutNav (val), getActiveTabState (val), GetFocusNavigationStore (val)
    -- upvalues: shouldNavigateTabs (val), getAdjacentTabName (val), FFlagExpChatStickyTabs (val)
    -- upvalues: FFlagExpChatStickyTabsLogExposure (val), logStickyTabsExposure (val), selectTabByType (val), Tab (val)
    -- upvalues: u103 (val), Value (val), chatTabNavigationSignal (val), GuiService (val)
    -- types: a1: table
    local contextActionService = a1.contextActionService

    if not contextActionService then
        contextActionService = ContextActionService
    end

    local u5 = useSelector(selectIsChatHotkeyEnabled)
    local u7 = useSelectedTabType()
    local u10 = useSelector(selectDevDefinedFocusKeyCode)
    local u12 = useDispatch()
    local u14 = useStore()
    local u22 = nil

    if FocusNavigationExperiment.isExposureLoggingEnabled then
        u22 = React.useRef(false)
    end

    local v1 = {u5, u7, u10, contextActionService, u12}
    React.useEffect(
        function()
            -- Line: 124
            -- upvalues: u5 (val), Config (upval), u10 (val), u7 (val), getTabShortcutBehavior (upval), u12 (val)
            -- upvalues: FocusChatHotKeyActivated (upval), contextActionService (val)
            local v1 = contextActionService
            local Keyboard = Enum.UserInputType.Keyboard

            v1:BindCoreAction(
                "ExpChatFocusHotKey",
                function(a1, a2, a3)
                    -- Line: 125
                    -- upvalues: u5 (upval), Config (upval), u10 (upval), u7 (upval), getTabShortcutBehavior (upval)
                    -- upvalues: u12 (upval), FocusChatHotKeyActivated (upval)
                    -- types: a1: string, a3: userdata
                    if not u5 then
                        return Enum.ContextActionResult.Pass
                    end

                    if a2 == Enum.UserInputState.Begin and a3 ~= nil then
                        local KeyCode = a3.KeyCode

                        if KeyCode ~= Config.ChatInputBarDefaultFocusKeyCode and KeyCode ~= u10 then
                            return Enum.ContextActionResult.Pass
                        end

                        if u7 == nil then
                            return Enum.ContextActionResult.Pass
                        end

                        local v1 = getTabShortcutBehavior(u7)

                        if not v1.canOpenChat() then
                            return Enum.ContextActionResult.Pass
                        end

                        u12(FocusChatHotKeyActivated())

                        return v1.focus({keyCode = KeyCode}) or Enum.ContextActionResult.Sink
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                Keyboard
            )

            return function() -- Line: 159; upvalues: contextActionService (upval)
                contextActionService:UnbindCoreAction("ExpChatFocusHotKey")
            end
        end,
        v1
    )

    v1 = {u7}
    React.useEffect(
        function()
            -- Line: 166
            -- upvalues: FFlagExpChatGenericChatFocus (upval), u7 (val), getTabShortcutBehavior (upval)
            -- upvalues: chatFocusRequestSignal (upval)
            if FFlagExpChatGenericChatFocus and u7 ~= nil then
                local u4 = getTabShortcutBehavior(u7)
                local u9 = chatFocusRequestSignal:connect(function() -- Line: 171; upvalues: u4 (val)
                    if u4.focus ~= nil and u4.canOpenChat() then
                        u4.focus({keyCode = Enum.KeyCode.None})
                    end
                end)

                return function() -- Line: 177; upvalues: u9 (val)
                    u9.disconnect()
                end
            end
        end,
        v1
    )

    v1 = {contextActionService, u12, u14}
    React.useEffect(
        function()
            -- Line: 186
            -- upvalues: FFlagExpChatTabShortcutNav (upval), getActiveTabState (upval), u14 (val)
            -- upvalues: GetFocusNavigationStore (upval), shouldNavigateTabs (upval), getAdjacentTabName (upval)
            -- upvalues: u22 (ref), FocusNavigationExperiment (upval), FFlagExpChatStickyTabs (upval)
            -- upvalues: FFlagExpChatStickyTabsLogExposure (upval), logStickyTabsExposure (upval)
            -- upvalues: selectTabByType (upval), u12 (val), getTabShortcutBehavior (upval), Tab (upval), u103 (upval)
            -- upvalues: contextActionService (val), Value (upval), chatTabNavigationSignal (upval)
            if not FFlagExpChatTabShortcutNav then
                return
            end

            local function tryNavigateTabs(a1, a2)
                -- Line: 196
                -- upvalues: getActiveTabState (upval), u14 (upval), GetFocusNavigationStore (upval)
                -- upvalues: shouldNavigateTabs (upval), getAdjacentTabName (upval), u22 (upval)
                -- upvalues: FocusNavigationExperiment (upval), FFlagExpChatStickyTabs (upval)
                -- upvalues: FFlagExpChatStickyTabsLogExposure (upval), logStickyTabsExposure (upval)
                -- upvalues: selectTabByType (upval), u12 (upval), getTabShortcutBehavior (upval), Tab (upval)
                -- types: a1: number, a2: boolean?
                local v1, v2 = getActiveTabState(u14)

                if v1 == nil or v2[v1] == nil then
                    return false
                end

                local v3 = GetFocusNavigationStore(false)
                local v4 = {}

                for i, j in v2 do
                    table.insert(
                        v4,
                        {name = j.name, tabIndex = j.tabIndex}
                    )
                end

                local v5 = shouldNavigateTabs
                local v6 = {isTabBarVisible = v3.getIsTabBarVisible(false), tabCount = #v4}
                local v7 = true

                if a2 ~= true then
                    v7 = v3.getIsChatFocused()
                end

                v6.isChatFocused = v7

                if not v5(v6) then
                    return false
                end

                v6 = getAdjacentTabName(v4, v1, a1)

                if v6 == nil then
                    return false
                end

                v7 = v2[v6]

                if u22 and not u22.current then
                    u22.current = true
                    FocusNavigationExperiment.logExposure()
                end

                if not FocusNavigationExperiment.isTabNavEnabled then
                    return false
                end

                if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposure then
                    logStickyTabsExposure(v6, v1)
                end

                selectTabByType(
                    u12,
                    {shouldReorderTabs = false, channelName = v6, tabType = v7.type}
                )

                v3.clearChatInputBarFocusRequest()
                ;(getTabShortcutBehavior(v7.type)).focus({keyCode = Tab})
                v3.requestTabNavFocus(v6)

                return true
            end

            local v1 = contextActionService
            local v2 = Value
            local v3 = Tab
            local ButtonR1 = Enum.KeyCode.ButtonR1
            local ButtonL1 = Enum.KeyCode.ButtonL1

            v1:BindCoreActionAtPriority(
                "ExpChatTabShortcutNav",
                function(a1, a2, a3)
                    -- Line: 253
                    -- upvalues: u103 (upval), Tab (upval), tryNavigateTabs (val)
                    -- types: a1: string, a3: userdata
                    if a2 == Enum.UserInputState.Begin and a3 ~= nil then
                        local v1 = u103[a3.KeyCode]

                        if a3.KeyCode == Tab then
                            v1 = if not a3:IsModifierKeyDown(Enum.ModifierKey.Shift) then 1 else -1
                        end

                        if v1 == nil then
                            return Enum.ContextActionResult.Pass
                        end

                        if tryNavigateTabs(v1) then
                            return Enum.ContextActionResult.Sink
                        end

                        return Enum.ContextActionResult.Pass
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                v2,
                v3,
                ButtonR1,
                ButtonL1
            )

            local u18 = chatTabNavigationSignal:connect(function(a1)
                -- Line: 291
                -- upvalues: tryNavigateTabs (val)
                -- types: a1: number
                tryNavigateTabs(a1, true)
            end)

            return function() -- Line: 295; upvalues: contextActionService (upval), u18 (val)
                contextActionService:UnbindCoreAction("ExpChatTabShortcutNav")
                u18.disconnect()
            end
        end,
        v1
    )

    v1 = {contextActionService}
    React.useEffect(
        function()
            -- Line: 303
            -- upvalues: FFlagExpChatTabShortcutNav (upval), GetFocusNavigationStore (upval), GuiService (upval)
            -- upvalues: contextActionService (val), Value (upval)
            if not FFlagExpChatTabShortcutNav then
                return
            end

            local v1 = contextActionService
            local v2 = Value
            local Escape = Enum.KeyCode.Escape

            v1:BindCoreActionAtPriority(
                "ExpChatShortcutNavEscape",
                function(a1, a2, a3)
                    -- Line: 308
                    -- upvalues: GetFocusNavigationStore (upval), GuiService (upval)
                    -- types: a1: string, a3: userdata
                    if a2 ~= Enum.UserInputState.Begin
                        or not GetFocusNavigationStore(false).getIsChatFocused() then
                        return Enum.ContextActionResult.Pass
                    end

                    GuiService.SelectedCoreObject = nil

                    return Enum.ContextActionResult.Sink
                end,
                false,
                v2,
                Escape
            )

            return function() -- Line: 331; upvalues: contextActionService (upval)
                contextActionService:UnbindCoreAction("ExpChatShortcutNavEscape")
            end
        end,
        v1
    )

    return nil
end