-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.ChatLandingSearchRow
-- Decompile time: 4.91 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local EnumScreens = require(AppChat.EnumScreens)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local SearchRow = require(Parent.SocialCommon.SearchRow)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)

local function getFilterText(a1) -- Line: 46; upvalues: GetTopBarStore (val), EnumScreens (val)
    return GetTopBarStore(a1).getScreenTopBar(EnumScreens.ChatLanding)(a1).filterText
        or ""
end

local function getShouldAutoFocus(a1) -- Line: 50; upvalues: GetTopBarStore (val), EnumScreens (val)
    return GetTopBarStore(a1).getScreenTopBar(EnumScreens.ChatLanding)(a1).shouldAutoFocusCenter
        or false
end

return function(a1)
    -- Line: 54
    -- upvalues: GetTopBarStore (val), useSignalBinding (val), getFilterText (val), useSignalState (val)
    -- upvalues: getShouldAutoFocus (val), useTelemetry (val), ChatLandingTelemetryLayer (val), useLocalization (val)
    -- upvalues: React (val), EnumScreens (val), ChatLandingTelemetryEvents (val), SearchRow (val)
    -- types: a1: table
    local v1 = a1.hasExit ~= false
    local reportFocusAsSearchEntry = a1.reportFocusAsSearchEntry
    local setScreenTopBar = GetTopBarStore(false).setScreenTopBar
    local v2 = useSignalBinding(getFilterText)
    local u15 = useSignalState(getShouldAutoFocus)
    local u19 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local v3 = useLocalization({cancelText = "Feature.Chat.Action.Cancel", placeholder = "Feature.Chat.Label.SearchWord"})
    local v4 = {u15, setScreenTopBar}

    React.useEffect(
        function() -- Line: 69; upvalues: u15 (val), setScreenTopBar (val), EnumScreens (upval)
            if u15 then
                setScreenTopBar(
                    EnumScreens.ChatLanding,
                    {shouldAutoFocusCenter = false}
                )
            end
        end,
        v4
    )

    return React.createElement(
        SearchRow,
        {
            exitTestId = "ChatLandingSearch",
            text = v2,
            placeholder = v3.placeholder,
            onChanged = React.useCallback(
                function(a1) -- Line: 77; upvalues: setScreenTopBar (val), EnumScreens (upval); types: a1: string
                    setScreenTopBar(
                        EnumScreens.ChatLanding,
                        {filterText = a1}
                    )
                end,
                {setScreenTopBar}
            ),
            onExit = if not v1 then
                nil
            else
                (React.useCallback(
                    function() -- Line: 84; upvalues: setScreenTopBar (val), EnumScreens (upval)
                        setScreenTopBar(
                            EnumScreens.ChatLanding,
                            {shouldRenderCenter = false, filterText = ""}
                        )
                    end,
                    {setScreenTopBar}
                )),
            exitVariant = a1.exitVariant,
            cancelText = v3.cancelText,
            shouldAutoFocus = u15,
            onFocusGained = if not reportFocusAsSearchEntry then
                nil
            else
                (React.useCallback(
                    function() -- Line: 91; upvalues: u19 (val), ChatLandingTelemetryEvents (upval)
                        u19.emit(
                            ChatLandingTelemetryEvents.ChatLandingSearchBtnClicked,
                            {}
                        )
                    end,
                    {u19}
                )),
            height = a1.height,
            paddingHorizontal = a1.paddingHorizontal,
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId or "ChatSearchField",
        }
    )
end