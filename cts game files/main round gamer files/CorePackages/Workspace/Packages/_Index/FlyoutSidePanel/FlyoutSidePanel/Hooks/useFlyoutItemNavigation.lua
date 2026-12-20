-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutItemNavigation
-- Decompile time: 10.33 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlags.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local FFlagFlyoutResolveItemContextOnActivation = require(FlyoutSidePanel.Flags.FFlagFlyoutResolveItemContextOnActivation)
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local LinkingProtocol = require(Parent.LinkingProtocol)
local DeepLinkSource = LinkingProtocol.Enums.DeepLinkSource
local default = LinkingProtocol.LinkingProtocol.default
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local u86 = game:DefineFastString("FlyoutGiftCardSourceParam", "flyout-side-panel")

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: useDispatch (val), useNavigation (val), useSelector (val), useAppPolicy (val), useRoactService (val)
    -- upvalues: AppEventIngestService (val), React (val), FFlagFlyoutResolveItemContextOnActivation (val)
    -- upvalues: AppPage (val), FFlagEnableArgus (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), FFlagEnableGroupSidebarSdui (val), default (val), DeepLinkSource (val)
    -- upvalues: FlyoutContentSettings (val), u86 (val), FFlagFlyoutFilterWebViewsAndBrowserLinks (val)
    -- upvalues: FlyoutAnalytics (val)
    -- types: a2: function, a3: function?
    local u4 = useDispatch()
    local u6 = useNavigation()
    local u9 = useSelector(function(a1) -- Line: 40
        return a1.LocalUserId
    end)
    local u12 = useAppPolicy(function(a1) -- Line: 43
        return a1.getGiftCardSourceRefOverride()
    end)
    local u15 = useAppPolicy(function(a1) -- Line: 46
        return a1
    end)
    local u18 = useRoactService(AppEventIngestService)

    return React.useCallback(
        function()
            -- Line: 52
            -- upvalues: a2 (val), FFlagFlyoutResolveItemContextOnActivation (upval), a1 (val), AppPage (upval)
            -- upvalues: u6 (val), FFlagEnableArgus (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u4 (val), NavigateDown (upval), FFlagEnableGroupSidebarSdui (upval)
            -- upvalues: default (upval), DeepLinkSource (upval), FlyoutContentSettings (upval), u9 (val), u12 (val)
            -- upvalues: u86 (upval), a3 (val), u15 (val), FFlagFlyoutFilterWebViewsAndBrowserLinks (upval)
            -- upvalues: FlyoutAnalytics (upval), u18 (val)
            local v1
            a2()

            local url = nil
            local context = if not FFlagFlyoutResolveItemContextOnActivation then
                a1.context
            else
                if not a1.getContext then a1.context else a1.getContext()

            if context then
                if context.url then
                    url = context.url
                elseif context.appPage then
                    local appPage = context.appPage

                    if appPage == AppPage.CoHubMyConnections then
                        u6.navigate(appPage)
                    elseif not FFlagEnableArgus then
                        if appPage ~= AppPage.Moments then
                            v1 = {
                                name = appPage,
                                extraProps = if not FFlagEnableGroupSidebarSdui then nil else context.extraProps,
                            }

                            if not FFlagSignalsNavP3Dispatch then
                                u4(NavigateDown(v1))
                            else
                                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                            end
                        else
                            u6.navigate(
                                appPage,
                                {source = "flyout_menu"}
                            )
                        end
                    elseif appPage == AppPage.Moments then
                        v1 = {source = "flyout_menu", name = AppPage.MomentsImmersive}

                        if not FFlagSignalsNavP3Dispatch then
                            u4(NavigateDown(v1))
                        else
                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        end
                    elseif appPage ~= AppPage.Moments then
                        v1 = {
                            name = appPage,
                            extraProps = if not FFlagEnableGroupSidebarSdui then nil else context.extraProps,
                        }

                        if not FFlagSignalsNavP3Dispatch then
                            u4(NavigateDown(v1))
                        else
                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                        end
                    else
                        u6.navigate(
                            appPage,
                            {source = "flyout_menu"}
                        )
                    end
                elseif context.appUri then
                    local appUri = context.appUri
                    ;(default:isURLRegistered(appUri)):andThen(function(a1)
                        -- Line: 96
                        -- upvalues: default (upval), appUri (val), DeepLinkSource (upval)
                        if a1 then
                            if default:isInternalDlicEnabled() then
                                local v1 = default:createInternalDlic(appUri, DeepLinkSource.LuaInternal)
                                default:detectDeeplinkIntent(v1)

                                return
                            end

                            default:detectURL(appUri)
                        end
                    end)
                elseif context.urlGenerator then
                    local urlGenerator = context.urlGenerator

                    if a1.itemType == FlyoutContentSettings.ItemType.Inventory then
                        url = urlGenerator(u9)
                    elseif a1.itemType ~= FlyoutContentSettings.ItemType.GiftCards then
                        if a1.itemType == FlyoutContentSettings.ItemType.CreateGames then
                            url = urlGenerator(a3)
                        elseif a1.itemType == FlyoutContentSettings.ItemType.Terms
                            or a1.itemType == FlyoutContentSettings.ItemType.Privacy then
                            url = urlGenerator(u9, u15)
                        end
                    elseif u12 and u12 ~= "" then
                        url = urlGenerator(u12 .. "-" .. u86)
                    end
                end
            end

            if url then
                local v2 = FFlagFlyoutFilterWebViewsAndBrowserLinks

                if v2 then
                    v2 = false

                    if context ~= nil then
                        v2 = false

                        if context.destinationType == FlyoutContentSettings.DestinationType.WebLink then
                            v2 = u15.shouldUseExternalBrowserForMorePageItem()
                        end
                    end
                end

                if not v2 then
                    v1 = {
                        name = AppPage.GenericWebPage,
                        detail = url,
                        extraProps = {titleKey = a1.textKey},
                    }

                    if not FFlagSignalsNavP3Dispatch then
                        u4(NavigateDown(v1))
                    else
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    end
                else
                    default:openURL(url)
                end
            end

            FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent(u18, a1.itemType, u9, url)
        end,
        {a1, a2, u9, u12, u18, a3, u4, u15, u6.navigate}
    )
end