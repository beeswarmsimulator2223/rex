-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.LegacyTwoTabsBody
-- Decompile time: 25.12 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local View = Foundation.View
local Theme = Foundation.Enums.Theme
local LocalizationService = game:GetService("LocalizationService")
local InExperienceLocales = require(Parent.InExperienceLocales)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local useLegacyVisibilityMirror = require(Parent_2.Hooks.useLegacyVisibilityMirror)
local LeaderboardTabs = require(Parent_2.Components.Presentation.LeaderboardTabs)
local PlatformLeaderboardView = require(Parent_2.Components.Presentation.PlatformLeaderboardView)
local Constants = require(Parent_2.Common.Constants)
local FFlagPlayerListFixPlatformLeaderboardSizing = require(Parent_2.Flags.FFlagPlayerListFixPlatformLeaderboardSizing)
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)
local FFlagPlayerListTwoTabsOnLegacyPerformance = require(Parent_2.Flags.FFlagPlayerListTwoTabsOnLegacyPerformance)
local FFlagPlatformLeaderboardsExposure3Enabled = require(Parent_2.Flags.FFlagPlatformLeaderboardsExposure3Enabled)

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: React (val), FFlagPlayerListLocalizeGameText (val), InExperienceLocales (val)
    -- upvalues: LocalizationService (val), FFlagPlayerListTwoTabsOnLegacyPerformance (val)
    -- upvalues: useLegacyVisibilityMirror (val), SignalsReact (val), FFlagPlayerListFixPlatformLeaderboardSizing (val)
    -- upvalues: Constants (val), View (val), PlatformLeaderboardView (val), LeaderboardTabs (val)
    -- upvalues: FFlagPlatformLeaderboardsExposure3Enabled (val), LocalizationProvider (val), FoundationProvider (val)
    -- upvalues: Theme (val)
    -- types: a1: table
    local serverBody, v1
    local server_2, server = React.useState("server")
    local v2 = nil

    if FFlagPlayerListLocalizeGameText then
        v2 = React.useMemo(
            function() -- Line: 46; upvalues: InExperienceLocales (upval), LocalizationService (upval)
                return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
            end,
            {}
        )
    end

    local v3 = React.useCallback(
        function() -- Line: 51; upvalues: server (val)
            server("server")
        end,
        {}
    )
    local isVisible = if not FFlagPlayerListTwoTabsOnLegacyPerformance then
        SignalsReact.useSignalState((useLegacyVisibilityMirror(a1.isVisible)))
    else
        a1.isVisible
    local v4 = true

    if server_2 ~= "server" then
        v4 = not isVisible
    end

    local v5 = a1.platformBodyHeight == nil

    if not v4 then
        v1 = if server_2 ~= "friends" then "Global" else "Friends"
        local platformBodyHeight = a1.platformBodyHeight

        if FFlagPlayerListFixPlatformLeaderboardSizing and platformBodyHeight ~= nil then
            platformBodyHeight = math.max(platformBodyHeight, Constants.PLATFORM_BODY_MIN_HEIGHT)
        end

        serverBody = React.createElement(
            "Frame",
            {
                Name = "LegacyTwoTabsPlatformBody",
                LayoutOrder = 3,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Size = if not platformBodyHeight then
                    UDim2.new(1, 0, 1, 0)
                else
                    UDim2.new(1, 0, 0, platformBodyHeight),
                BackgroundColor3 = a1.backgroundColor,
                BackgroundTransparency = a1.backgroundTransparency,
            },
            {
                FlexRoot = React.createElement(
                    View,
                    {tag = "col", Size = UDim2.fromScale(1, 1)},
                    {
                        PlatformLeaderboardView = React.createElement(
                            PlatformLeaderboardView,
                            {
                                layoutOrder = 1,
                                tab = v1,
                                legacyPanelBackgroundColor = a1.backgroundColor,
                                legacyPanelBackgroundTransparency = a1.backgroundTransparency,
                            }
                        ),
                    }
                ),
            }
        )
    else
        serverBody = if not v5 then
            a1.serverBody
        else
            React.createElement(
                "Frame",
                {
                    Name = "LegacyTwoTabsServerBody",
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                },
                {ServerBody = a1.serverBody}
            )
    end

    v1 = {BackgroundTransparency = 1, LayoutOrder = a1.layoutOrder}
    local v6 = if not v5 then UDim2.new(1, 0, 0, 0) else UDim2.fromScale(1, 1)
    v1.Size = v6

    if not v5 then
        v1.AutomaticSize = Enum.AutomaticSize.Y
    end

    v6 = React.createElement(
        "Frame",
        v1,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
            TabsRow = React.createElement(
                "Frame",
                {
                    Name = "LegacyTwoTabsTabsRow",
                    LayoutOrder = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundColor3 = a1.backgroundColor,
                    BackgroundTransparency = a1.backgroundTransparency,
                },
                {
                    LeaderboardTabs = React.createElement(
                        LeaderboardTabs,
                        {
                            activeTabId = server_2,
                            onActivated = server,
                            onPlatformTabsUnavailable = v3,
                            isVisible = if not FFlagPlatformLeaderboardsExposure3Enabled then nil else a1.isVisible,
                        }
                    ),
                }
            ),
            TitleBar = if not v4 then nil else a1.titleBar,
            Body = serverBody,
        }
    )

    if FFlagPlayerListLocalizeGameText then
        v6 = React.createElement(
            LocalizationProvider,
            {localization = v2},
            {Column = v6}
        )
    end

    return React.createElement(
        FoundationProvider,
        {theme = Theme.Dark},
        {Column = v6}
    )
end)