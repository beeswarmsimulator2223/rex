-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.TopBanner.TopBanner
-- Decompile time: 7.28 ms

local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationService = game:GetService("LocalizationService")
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local ChatBoxContextMenu = require(Parent.ChatLineReporting).ChatBoxContextMenu
local Constants = require(Parent.ChatLineReporting).Constants
local GetFFlagMemoizeChatReportingMenu = require(Parent.SharedFlags).GetFFlagMemoizeChatReportingMenu
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local View = Foundation.View
local getFFlagChatWindowUseCallbackOptimizations = require(ExpChat.Flags.getFFlagChatWindowUseCallbackOptimizations)
local u63 = game:DefineFastFlag("ExpChatTopBannerZIndexFix", false)
local u70 = require(ExpChat.Stores.GetFocusNavigationStore)(false)

local function v1(a1)
    -- Line: 29
    -- upvalues: React (val), Localization (val), LocalizationService (val), ReactFocusNavigation (val)
    -- upvalues: SignalsReact (val), u70 (val), GuiService (val), Constants (val), u63 (val), View (val)
    -- upvalues: getFFlagChatWindowUseCallbackOptimizations (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: LocalizationProvider (val), ChatBoxContextMenu (val), GetFFlagMemoizeChatReportingMenu (val)
    local v1
    local u4 = React.useRef(nil)
    local u8, u9 = React.useState(false)
    local v2 = Localization.new(LocalizationService.RobloxLocaleId)
    local u17 = ReactFocusNavigation.useFocusGuiObject()
    local u22 = SignalsReact.useSignalState(u70.getChatInputBarFocused)
    local useCallback = React.useCallback
    local v3 = {u22, u17, a1.onUnfocus}
    local u30 = useCallback(
        function() -- Line: 37; upvalues: a1 (val), u22 (val), u4 (val), u17 (val), GuiService (upval)
            a1.onUnfocus()

            if u22 and u4.current then
                u17(u4.current)

                GuiService.SelectedCoreObject = nil
            end
        end,
        v3
    )
    local u34 = React.useRef(u30)
    local v4 = {u30}

    React.useEffect(
        function() -- Line: 55; upvalues: u34 (val), u30 (val)
            u34.current = u30
        end,
        v4
    )

    v4 = {u8}
    React.useEffect(
        function() -- Line: 59; upvalues: u8 (val), u34 (val)
            return function() -- Line: 60; upvalues: u8 (upval), u34 (upval)
                if u8 and u34.current then
                    u34.current()
                end
            end
        end,
        v4
    )

    v4 = {u22, u8}
    React.useEffect(
        function() -- Line: 68; upvalues: u22 (val), u8 (val), u9 (val)
            if u22 and u8 then
                return function() -- Line: 71; upvalues: u9 (upval)
                    u9(false)
                end
            end

            return nil
        end,
        v4
    )

    local createElement = React.createElement
    v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, Constants.TopBannerSize)}
    v4.ZIndex = if not u63 then nil else 2
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        tag = "auto-xy padding-small radius-medium align-x-center align-y-center",
        Size = UDim2.new(0, Constants.IconButtonSize, 0, Constants.IconButtonSize),
        Position = UDim2.new(1, Constants.IconButtonPositionXOffset, 0, Constants.IconButtonPositionYOffset),
    }

    if not getFFlagChatWindowUseCallbackOptimizations() then
        function v1() -- Line: 102; upvalues: u9 (val), a1 (val)
            u9(true)
            a1.onFocus()
        end
    else
        local useCallback_2 = React.useCallback
        local v7 = {u9, a1.onFocus}
        v1 = useCallback_2(
            function() -- Line: 98; upvalues: u9 (val), a1 (val)
                u9(true)
                a1.onFocus()
            end,
            v7
        )
    end

    v6.onActivated = v1
    v6.ref = u4
    v5.DotMenu = createElement_2(
        View,
        v6,
        React.createElement(
            Icon,
            {
                name = IconName.ThreeDotsHorizontal,
                size = IconSize.Large,
                style = {Transparency = a1.iconTransparency},
            }
        )
    )
    local createElement_4 = React.createElement
    v1 = {}
    v1.ContextMenu = if not u8 then
        nil
    else
        React.createElement(
            ChatBoxContextMenu,
            {
                setContextMenuOpen = u9,
                backgroundColor3 = a1.backgroundColor3,
                backgroundTransparency = a1.backgroundTransparency,
                getMessages = if not GetFFlagMemoizeChatReportingMenu() then nil else a1.getMessages,
                messages = if GetFFlagMemoizeChatReportingMenu() then nil else a1.messages,
            }
        )
    v5.LocalizationProvider = createElement_4(
        LocalizationProvider,
        {localization = v2},
        v1
    )

    return createElement("Frame", v4, v5)
end

if GetFFlagMemoizeChatReportingMenu() then
    return (React.memo(v1))
end

return v1