-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Config.FlyoutContentSettings
-- Decompile time: 13.03 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local Constants = require(script.Parent.Parent.Constants)
local FAVORITES_URI = Constants.FAVORITES_URI
local CONTINUE_PLAYING_URI = Constants.CONTINUE_PLAYING_URI
local SharedFlags = require(Parent.SharedFlags)
local GetFStringPlatformEventUrl = SharedFlags.GetFStringPlatformEventUrl
local v1 = game:DefineFastString("FlyoutMomentsPlaceURI", "roblox://experiences/start?placeId=119524072047648")
local v2 = game:DefineFastString("FlyoutLearnPlaceURI", "roblox://experiences/start?placeId=92498145666402")
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local FFlagEnableBlackbirdOnFlyoutMenu = SharedFlags.FFlagEnableBlackbirdOnFlyoutMenu
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local FFlagFlyoutSidePanelTradesEntry = require(script.Parent.Parent.Flags.FFlagFlyoutSidePanelTradesEntry)
local FFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlags.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagEnableLuaCommunityList = SharedFlags.FFlagEnableLuaCommunityList
local FFlagFlyoutResolveItemContextOnActivation = require(FlyoutSidePanel.Flags.FFlagFlyoutResolveItemContextOnActivation)
local FFlagEnableChartsInFlyout = SharedFlags.FFlagEnableChartsInFlyout
local FFlagUserLibrary = SharedFlags.FFlagUserLibrary
local FFlagRenameMessagesToInbox = SharedFlags.FFlagRenameMessagesToInbox
local CommunityListRouting = require(Parent.Groups).CommunityListRouting
local v3 = {
    Favorites = "Favorites",
    ContinuePlaying = "ContinuePlaying",
    Inventory = "Inventory",
    Connections = "Connections",
    Communities = "Communities",
    Messages = "Messages",
    Settings = "Settings",
    AdjustScreen = "AdjustScreen",
    HelpAndSafety = "HelpAndSafety",
    Moments = "Moments",
    Charts = "Charts",
    UserLibrary = "UserLibrary",
    Learn = "Learn",
    CreateGames = "CreateGames",
    Premium = "Premium",
    GiftCards = "GiftCards",
    Redeem = "Redeem",
    Trades = "Trades",
    Events = "Events",
    RobuxPill = "RobuxPill",
    QuickSignin = "QuickSignin",
    ReportLogs = "ReportLogs",
    Profile = "Profile",
    Terms = "Terms",
    Privacy = "Privacy",
}
local v4 = {
    [v3.Premium] = "BuildersClub",
    [v3.Connections] = "Friends",
    [v3.Moments] = "RM",
    [v3.Communities] = "Groups",
    [v3.HelpAndSafety] = "SafetySupport",
    [v3.Events] = "TheHunt",
    [v3.QuickSignin] = "Login Code",
}
local v5 = {
    [v3.Favorites] = "Feature.Catalog.Label.Favorites",
    [v3.ContinuePlaying] = "Feature.FlyoutSidePanel.Action.ContinuePlaying",
    [v3.Inventory] = "CommonUI.Features.Label.Inventory",
    [v3.Connections] = "CommonUI.Features.Label.Friends",
    [v3.Communities] = "CommonUI.Features.Label.Groups",
}
local v6 = if not FFlagRenameMessagesToInbox then
    "CommonUI.Features.Label.Messages"
else
    "CommonUI.Features.Label.Inbox"
v5[v3.Messages] = v6
v5[v3.Settings] = "CommonUI.Features.Label.Settings"
v5[v3.AdjustScreen] = "CommonUI.Features.Label.AdjustScreen"
v5[v3.HelpAndSafety] = "CommonUI.Features.Label.HelpAndSafety"
v5[v3.Moments] = "CommonUI.Features.Label.RM"
v5[v3.Charts] = "CommonUI.Features.Label.Charts"
v5[v3.UserLibrary] = "Feature.UserLibrary.Label.Library"
v5[v3.Learn] = "CommonUI.Features.Label.Learn"
v5[v3.CreateGames] = "CommonUI.Features.Label.CreateGames"
v5[v3.Premium] = "CommonUI.Features.Label.Premium"
v5[v3.GiftCards] = "CommonUI.Features.Label.GiftCards"
v5[v3.Redeem] = "CommonUI.Features.Label.Redeem"
v5[v3.Trades] = "CommonUI.Features.Label.Trades"
v5[v3.Events] = "CommonUI.Features.Label.TheHunt"
v5[v3.Terms] = "CommonUI.Features.Label.Terms"
v5[v3.Privacy] = "CommonUI.Features.Label.Privacy"
local u136 = {
    WebView = "WebView",
    WebLink = "WebLink",
    AppPage = "AppPage",
    GameSortDeeplink = "GameSortDeeplink",
    PlaceLaunch = "PlaceLaunch",
}

local function getResolvedItemContext(a1)
    -- Line: 135
    -- upvalues: FFlagFlyoutResolveItemContextOnActivation (val)
    -- types: a1: table
    if FFlagFlyoutResolveItemContextOnActivation and a1.getContext then
        return (a1.getContext())
    end

    return a1.context
end

local function getDestinationType(a1)
    -- Line: 139
    -- upvalues: FFlagFlyoutResolveItemContextOnActivation (val)
    -- types: a1: table
    local context = if not FFlagFlyoutResolveItemContextOnActivation then
        a1.context
    else
        if not a1.getContext then a1.context else a1.getContext()

    if context then
        return context.destinationType
    end

    return nil
end

local function itemRequiresWebView(a1, a2)
    -- Line: 144
    -- upvalues: FFlagFlyoutResolveItemContextOnActivation (val), u136 (val)
    -- types: a1: table, a2: boolean?
    local context = if not FFlagFlyoutResolveItemContextOnActivation then
        a1.context
    else
        if not a1.getContext then a1.context else a1.getContext()
    local destinationType = if not context then nil else context.destinationType
    local v1 = true

    if destinationType ~= u136.WebView then
        v1 = false

        if destinationType == u136.WebLink then
            v1 = not a2
        end
    end

    return v1
end

local function itemIsGameSortDeeplink(a1)
    -- Line: 150
    -- upvalues: FFlagFlyoutResolveItemContextOnActivation (val), u136 (val)
    -- types: a1: table
    local context = if not FFlagFlyoutResolveItemContextOnActivation then
        a1.context
    else
        if not a1.getContext then a1.context else a1.getContext()
    return (if not context then nil else context.destinationType) == u136.GameSortDeeplink
end

local v7 = FFlagEnableLuaCommunityList and FFlagFlyoutResolveItemContextOnActivation
local v8 = {}
v8[v3.Favorites] = {
    itemType = v3.Favorites,
    textKey = v5[v3.Favorites],
    icon = BuilderIcons.Icon.Bookmark,
    context = {appUri = FAVORITES_URI, destinationType = u136.GameSortDeeplink},
}
v8[v3.ContinuePlaying] = {
    itemType = v3.ContinuePlaying,
    textKey = v5[v3.ContinuePlaying],
    icon = BuilderIcons.Icon.ClockSpinReverse,
    context = {appUri = CONTINUE_PLAYING_URI, destinationType = u136.GameSortDeeplink},
}
v8[v3.Inventory] = {
    itemType = v3.Inventory,
    textKey = v5[v3.Inventory],
    icon = BuilderIcons.Icon.Backpack,
    context = {
        urlGenerator = function(a1) -- Line: 180; upvalues: UrlBuilder (val)
            return a1 and UrlBuilder.user.inventory({userId = a1}) or nil
        end,
        destinationType = u136.WebView,
    },
}
v8[v3.Connections] = {
    itemType = v3.Connections,
    textKey = v5[v3.Connections],
    icon = BuilderIcons.Icon.TwoPeople,
    context = {appPage = AppPage.CoHubMyConnections, destinationType = u136.AppPage},
}
local Communities = v3.Communities
v8[Communities] = {
    itemType = v3.Communities,
    textKey = v5[v3.Communities],
    icon = BuilderIcons.Icon.ThreePeople,
    context = if not v7 then {url = UrlBuilder.static.groups(), destinationType = u136.WebView} else nil,
    getContext = if not v7 then
        nil
    else
        function()
            -- Line: 124
            -- upvalues: CommunityListRouting (val), AppPage (val), u136 (val), FFlagEnableGroupSidebarSdui (val)
            -- upvalues: UrlBuilder (val)
            if CommunityListRouting.getShouldUseLuaCommunityList() then
                return {
                    appPage = AppPage.Groups,
                    destinationType = u136.AppPage,
                    extraProps = if not FFlagEnableGroupSidebarSdui then nil else {enterFrom = "flyout_menu"},
                }
            end

            return {url = UrlBuilder.static.groups(), destinationType = u136.WebView}
        end,
}
v8[v3.Messages] = {
    itemType = v3.Messages,
    textKey = v5[v3.Messages],
    icon = BuilderIcons.Icon.Envelope,
    context = {url = UrlBuilder.static.messages(), destinationType = u136.WebView},
}
v8[v3.Settings] = {
    itemType = v3.Settings,
    textKey = v5[v3.Settings],
    icon = BuilderIcons.Icon.Gear,
    context = {appPage = AppPage.Settings, destinationType = u136.AppPage},
}
v8[v3.AdjustScreen] = {
    itemType = v3.AdjustScreen,
    textKey = v5[v3.AdjustScreen],
    icon = BuilderIcons.Icon.SquareDualArrowsToCorner,
    context = {appPage = AppPage.AdjustScreen, destinationType = u136.AppPage},
}
v8[v3.HelpAndSafety] = {
    itemType = v3.HelpAndSafety,
    textKey = v5[v3.HelpAndSafety],
    icon = BuilderIcons.Icon.ShieldLock,
    context = {appPage = AppPage.SafetySupport, destinationType = u136.AppPage},
}
local Moments = v3.Moments
v8[Moments] = {
    itemType = v3.Moments,
    textKey = v5[v3.Moments],
    icon = BuilderIcons.Icon.Moments,
    context = if not FFlagEnableArgus then
        {appUri = v1, destinationType = u136.PlaceLaunch}
    else
        {appPage = AppPage.Moments, destinationType = u136.AppPage},
}
local Charts = v3.Charts
local v9 = {
    itemType = v3.Charts,
    textKey = v5[v3.Charts],
    icon = BuilderIcons.Icon.ChartThreeVerticalBars,
}
v9.context = {
    appPage = if not FFlagEnableChartsInFlyout then
        nil
    else
        if not FlyoutSidePanelIXP.isChartsInFlyoutEnabled() then nil else AppPage.Games,
    destinationType = u136.AppPage,
}
v8[Charts] = v9
local UserLibrary = v3.UserLibrary
v8[UserLibrary] = {
    itemType = v3.UserLibrary,
    textKey = v5[v3.UserLibrary],
    icon = BuilderIcons.Icon.Bookmark,
    context = {
        appPage = if not FFlagUserLibrary then nil else AppPage.UserLibrary,
        destinationType = u136.AppPage,
    },
}
v8[v3.Learn] = {
    itemType = v3.Learn,
    textKey = v5[v3.Learn],
    icon = BuilderIcons.Icon.PersonGraduate,
    context = {appUri = v2, destinationType = u136.PlaceLaunch},
}
local CreateGames = v3.CreateGames
v9 = {
    itemType = v3.CreateGames,
    textKey = v5[v3.CreateGames],
    icon = BuilderIcons.Icon.Studio,
}
local v10 = {
    urlGenerator = function(a1) -- Line: 282
        return a1({utm_content = "side_panel"})
    end,
}
local WebLink = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then u136.WebView else u136.WebLink
v10.destinationType = WebLink
v9.context = v10
v8[CreateGames] = v9
v8[v3.Premium] = {
    itemType = v3.Premium,
    textKey = v5[v3.Premium],
    icon = BuilderIcons.Icon.Premium,
    context = {appPage = AppPage.BuildersClub, destinationType = u136.WebView},
}
local GiftCards = v3.GiftCards
v9 = {
    itemType = v3.GiftCards,
    textKey = v5[v3.GiftCards],
    icon = BuilderIcons.Icon.GiftCard,
}
v10 = {
    urlGenerator = function(a1) -- Line: 304; upvalues: UrlBuilder (val)
        return UrlBuilder.static.giftCards(a1)
    end,
}
local WebLink_2 = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then u136.WebView else u136.WebLink
v10.destinationType = WebLink_2
v9.context = v10
v8[GiftCards] = v9
local Redeem = v3.Redeem
v9 = {
    itemType = v3.Redeem,
    textKey = v5[v3.Redeem],
    icon = BuilderIcons.Icon.Wallet,
    context = {url = UrlBuilder.static.redeem(), destinationType = u136.WebView},
}
v8[Redeem] = v9
local Trades = v3.Trades

if not FFlagFlyoutSidePanelTradesEntry then
    v9 = nil
else
    v9 = {
        itemType = v3.Trades,
        textKey = v5[v3.Trades],
        icon = BuilderIcons.Icon.HandTwoArrowsHorizontal,
    }
    v9.context = {url = UrlBuilder.static.trades(), destinationType = u136.WebView}
end

v8[Trades] = v9
local Events = v3.Events
v9 = {
    itemType = v3.Events,
    textKey = v5[v3.Events],
    icon = BuilderIcons.Icon.CalendarStar,
}
v10 = {}
local v11 = if GetFStringPlatformEventUrl() == "" then
    UrlBuilder.static.help()
else
    UrlBuilder.fromString(GetFStringPlatformEventUrl())()
v10.url = v11
v10.destinationType = u136.WebView
v9.context = v10
v8[Events] = v9
local Terms = v3.Terms
v9 = {itemType = v3.Terms, textKey = v5[v3.Terms]}
v10 = {
    urlGenerator = function(a1, a2) -- Line: 347; upvalues: UrlBuilder (val)
        local v1 = nil

        if a2 then
            v1 = a2.getTermsOfUseLink()
        end

        if v1 == nil or v1 == "" then
            v1 = UrlBuilder.static.about.terms({useGameQQUrls = true})
        end

        return v1
    end,
}
local WebLink_3 = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then u136.WebView else u136.WebLink
v10.destinationType = WebLink_3
v9.context = v10
v8[Terms] = v9
local Privacy = v3.Privacy
v9 = {itemType = v3.Privacy, textKey = v5[v3.Privacy]}
v10 = {
    urlGenerator = function(a1, a2) -- Line: 366; upvalues: UrlBuilder (val)
        local v1 = nil

        if a2 then
            v1 = a2.getPrivacyPolicyLink()
        end

        if v1 == nil or v1 == "" then
            v1 = UrlBuilder.static.about.privacy({useGameQQUrls = true})
        end

        return v1
    end,
}
local WebLink_4 = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then u136.WebView else u136.WebLink
v10.destinationType = WebLink_4
v9.context = v10
v8[Privacy] = v9

if FFlagEnableBlackbird and FFlagEnableBlackbirdOnFlyoutMenu then
    v3.Blackbird = "Blackbird"
    v4[v3.Blackbird] = "Blackbird"
    v5[v3.Blackbird] = "CommonUI.Features.Label.X"
    v8[v3.Blackbird] = {
        itemType = v3.Blackbird,
        textKey = v5[v3.Blackbird],
        icon = Foundation.Enums.IconName.RobloxPlus,
        context = {appPage = AppPage.Blackbird, destinationType = u136.WebView},
    }
end

return {
    ItemType = v3,
    ItemTextKey = v5,
    ItemInfo = v8,
    EventNameMappings = v4,
    MomentsExperienceUri = v1,
    DestinationType = u136,
    itemRequiresWebView = itemRequiresWebView,
    itemIsGameSortDeeplink = itemIsGameSortDeeplink,
}