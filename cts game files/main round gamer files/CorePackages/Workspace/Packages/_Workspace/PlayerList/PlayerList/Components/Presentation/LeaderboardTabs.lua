-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LeaderboardTabs
-- Decompile time: 19.25 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local RobloxTranslator = require(Parent.RobloxTranslator)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local View = Foundation.View
local Tabs = Foundation.Tabs
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local usePlatformLeaderboard = require(Parent_2.Hooks.usePlatformLeaderboard)
local FallbackSignals = require(Parent_2.Common.FallbackSignals)
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)
local PlayerListVisibilityStore = require(Parent_2.Common.PlayerListVisibilityStore)
local FFlagPlatformLeaderboardsExposure3Enabled = require(Parent_2.Flags.FFlagPlatformLeaderboardsExposure3Enabled)
local FStringPlatformLeaderboardsExposure3Layer = require(Parent_2.Flags.FStringPlatformLeaderboardsExposure3Layer)

local function translateOrLegacy(a1, a2)
    -- Line: 26
    -- upvalues: RobloxTranslator (val)
    -- types: a1: string, a2: string
    local success, err = pcall(function() -- Line: 27; upvalues: RobloxTranslator (upval), a1 (val)
        return RobloxTranslator:FormatByKey(a1)
    end)

    if success and err and err ~= "" then
        return err
    end

    return a2
end

local u57 = {}
local v1 = {id = "server"}
local u59 = "CoreScripts.TextChat.ChannelTabs.Here"
local success, err = pcall(function() -- Line: 27; upvalues: RobloxTranslator (val), u59 (val)
    return RobloxTranslator:FormatByKey(u59)
end)
v1.text = if not success then "Here" else if not err then "Here" else if err == "" then "Here" else err
local v2 = {id = "friends"}
local u70 = "CommonUI.Features.Label.Friends"
local success_2, err_2 = pcall(function() -- Line: 27; upvalues: RobloxTranslator (val), u70 (val)
    return RobloxTranslator:FormatByKey(u70)
end)
v2.text = if not success_2 then
    "Friends"
else
    if not err_2 then "Friends" else if err_2 == "" then "Friends" else err_2
local v3 = {id = "global"}
local u83 = "CoreScripts.TextChat.ChannelTabs.Global2"
local success_3, err_3 = pcall(function() -- Line: 27; upvalues: RobloxTranslator (val), u83 (val)
    return RobloxTranslator:FormatByKey(u83)
end)
v3.text = if not success_3 then
    "Global"
else
    if not err_3 then "Global" else if err_3 == "" then "Global" else err_3
u57[1] = v1
u57[2] = v2
u57[3] = v3

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: usePlatformLeaderboard (val), FallbackSignals (val), SignalsReact (val)
    -- upvalues: FFlagPlatformLeaderboardsExposure3Enabled (val), PlayerListVisibilityStore (val), React (val)
    -- upvalues: IXPServiceWrapper (val), FStringPlatformLeaderboardsExposure3Layer (val)
    -- upvalues: FFlagPlayerListLocalizeGameText (val), useLocalization (val), u57 (val), View (val), Tabs (val)
    -- upvalues: InputSize (val), FillBehavior (val)
    -- types: a1: table
    local v1, v2
    local v3 = usePlatformLeaderboard()
    local u10 = SignalsReact.useSignalState(if v3 == nil then FallbackSignals.getHasActiveLeaderboard else v3.getHasActiveLeaderboard)

    if FFlagPlatformLeaderboardsExposure3Enabled then
        v1 = SignalsReact.useSignalState(PlayerListVisibilityStore.getEffectiveVisible)
        local isVisible = if a1.isVisible == nil then v1 else a1.isVisible
        local u24 = React.useRef(false)
        local v4 = {u10, isVisible}

        React.useEffect(
            function()
                -- Line: 64
                -- upvalues: isVisible (val), u10 (val), u24 (val), IXPServiceWrapper (upval)
                -- upvalues: FStringPlatformLeaderboardsExposure3Layer (upval)
                if isVisible and u10 and not u24.current then
                    u24.current = true
                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringPlatformLeaderboardsExposure3Layer)
                end
            end,
            v4
        )
    end

    if not FFlagPlayerListLocalizeGameText then
        v1 = u57
    else
        v2 = useLocalization({
            here = "CoreScripts.InGameMenu.Controls.Playerlist.Here",
            friends = "CoreScripts.InGameMenu.Controls.Playerlist.Friends",
            global = "CoreScripts.InGameMenu.Controls.Playerlist.Global",
        })
        v1 = {
            {id = "server", text = v2.here},
            {id = "friends", text = v2.friends},
            {id = "global", text = v2.global},
        }
    end

    local useEffect_2 = React.useEffect
    local v5 = {u10, a1.onPlatformTabsUnavailable}

    useEffect_2(
        function() -- Line: 88; upvalues: u10 (val), a1 (val)
            if not u10 and a1.onPlatformTabsUnavailable then
                a1.onPlatformTabsUnavailable()
            end
        end,
        v5
    )

    local useCallback = React.useCallback
    v5 = {a1.onActivated}
    v2 = useCallback(
        function(a1_2) -- Line: 94; upvalues: a1 (val)
            a1.onActivated((tostring(a1_2)))
        end,
        v5
    )

    if not u10 then
        return nil
    end

    return React.createElement(
        View,
        {
            Name = "CoreUI_LeaderboardTabs",
            tag = "col size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Tabs = React.createElement(
                Tabs,
                {
                    activeTabId = a1.activeTabId,
                    size = InputSize.Small,
                    fillBehavior = FillBehavior.Fill,
                    onActivated = v2,
                    tabs = v1,
                }
            ),
        }
    )
end)