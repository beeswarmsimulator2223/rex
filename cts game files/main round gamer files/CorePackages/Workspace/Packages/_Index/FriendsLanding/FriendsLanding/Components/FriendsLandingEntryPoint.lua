-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingEntryPoint
-- Decompile time: 7.52 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local Logger = dependencies.Logger
local RoactRodux = dependencies.RoactRodux
local RoactAppExperiment = dependencies.RoactAppExperiment
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingAnalytics = require(FriendsLanding.FriendsLandingAnalytics)
local Navigator = require(FriendsLanding.Navigator)
local EnumScreens = require(FriendsLanding.EnumScreens)
local filterStates = require(FriendsLanding.Friends.filterStates)
local memoize = dependencies.memoize
local SocialLibraries = dependencies.SocialLibraries
local BottomInsetBackground = dependencies.SocialCommon.Components.BottomInsetBackground
local compose = SocialLibraries.RoduxTools.compose
local mapStateToProps = require(script.mapStateToProps)
local mapDispatchToProps = require(script.mapDispatchToProps)
local getInitialFilter = require(script.getInitialFilter)
local getInitialSection = require(script.getInitialSection)
local withLocalization = dependencies.withLocalization
local getFStringSocialAddFriendsPageLayer = dependencies.getFStringSocialAddFriendsPageLayer
local FFlagFriendsPageAlwaysOpenPPV = require(Parent.SharedFlags).FFlagFriendsPageAlwaysOpenPPV
local FFlagFriendsDeepLinkInitialFilter = require(Parent.SharedFlags).FFlagFriendsDeepLinkInitialFilter
local FFlagFriendsDeepLinkScrollToCandidates = require(Parent.SharedFlags).FFlagFriendsDeepLinkScrollToCandidates

local function u66() -- Line: 31
end

local v1 = Roact.PureComponent:extend("FriendsLandingEntryPoint")
v1.defaultProps = {isLuobu = false, luaAppPages = {}}

function v1.init(a1)
    -- Line: 47
    -- upvalues: Logger (val), filterStates (val), EnumScreens (val), FFlagFriendsDeepLinkInitialFilter (val)
    -- upvalues: getInitialFilter (val), FFlagFriendsDeepLinkScrollToCandidates (val), getInitialSection (val)
    -- upvalues: Roact (val), u66 (val), memoize (val), FriendsLandingAnalytics (val)
    if a1.props.logger then
        Logger:setParent(a1.props.logger)
    end

    a1.state = {
        filter = filterStates.All,
        topBar = {[EnumScreens.FriendsLanding] = {shouldRenderCenter = false}},
    }

    if FFlagFriendsDeepLinkInitialFilter then
        a1.state.filter = getInitialFilter(a1.props.initialFilter)
    end

    if FFlagFriendsDeepLinkScrollToCandidates then
        a1.state.initialSection = getInitialSection(a1.props.initialSection, a1.state.filter)
    end

    a1.localization = {pageError = "CommonUI.Messages.Response.PageError"}

    function a1.setFilterKeys(a1_2)
        -- Line: 73
        -- upvalues: FFlagFriendsDeepLinkScrollToCandidates (upval), a1 (val), Roact (upval)
        assert(type(a1_2) == "string", "Expected value to be a string")

        if FFlagFriendsDeepLinkScrollToCandidates and a1_2 ~= a1.state.filter then
            a1:setState({filter = a1_2, initialSection = Roact.None})
            return
        end

        a1:setState({filter = a1_2})
    end

    function a1.showErrorToast(a1_2) -- Line: 83; upvalues: a1 (val), EnumScreens (upval); types: a1_2: string
        a1.props.navigation.navigate(
            EnumScreens.GenericToast,
            {toastProps = {toastContent = {toastTitle = a1_2}}}
        )
    end

    function a1.refreshPage(a1_2) -- Line: 93; upvalues: a1 (val), Logger (upval), u66 (upval)
        local refreshPageData = a1.props.refreshPageData
        local v1 = {
            localUserId = a1.props.localUserId,
            inactiveFriendsNetworkRequestStatus = a1.props.inactiveFriendsNetworkRequestStatus,
            onError = function() -- Line: 97; upvalues: a1 (upval), a1_2 (val), Logger (upval)
                a1.showErrorToast(a1_2.errorMessage)
                Logger:info("Refreshing FriendsLanding data failed")
            end,
        }
        local onResolve = a1_2.onResolve or u66
        v1.onResolve = onResolve

        return refreshPageData(v1)
    end

    a1.getAnalytics = memoize(function(a1_2) -- Line: 105; upvalues: FriendsLandingAnalytics (upval), a1 (val)
        return FriendsLandingAnalytics.Class.new(
            {
                Diag = a1.props.diagService,
                EventStream = a1.props.eventIngestService,
            },
            a1_2,
            a1.props.getLoadingTimeInfo
        )
    end)
end

function v1.render(a1)
    -- Line: 113
    -- upvalues: withLocalization (val), Roact (val), FriendsLandingAnalytics (val), FriendsLandingContext (val)
    -- upvalues: FFlagFriendsPageAlwaysOpenPPV (val), FFlagFriendsDeepLinkScrollToCandidates (val), Navigator (val)
    -- upvalues: BottomInsetBackground (val)
    return withLocalization(a1.localization)(function(a1_2)
        -- Line: 114
        -- upvalues: Roact (upval), FriendsLandingAnalytics (upval), a1 (val), FriendsLandingContext (upval)
        -- upvalues: FFlagFriendsPageAlwaysOpenPPV (upval), FFlagFriendsDeepLinkScrollToCandidates (upval)
        -- upvalues: Navigator (upval), BottomInsetBackground (upval)
        return Roact.createElement(
            FriendsLandingAnalytics.Context.Provider,
            {value = a1.getAnalytics(a1.props.localUserId)},
            {
                Roact.createElement(
                    FriendsLandingContext.Provider,
                    {
                        value = {
                            navigateToLuaAppPages = a1.props.navigateToLuaAppPages,
                            filter = a1.state.filter,
                            setFilterKeys = a1.setFilterKeys,
                            screenSize = a1.props.screenSize,
                            friendRequestCount = a1.props.friendRequestCount,
                            totalFriendCount = a1.props.totalFriendCount,
                            wideMode = a1.props.wideMode,
                            playerSearchPage = a1.props.luaAppPages.playerSearchPage,
                            diagService = a1.props.diagService,
                            eventIngestService = a1.props.eventIngestService,
                            isLuobu = a1.props.isLuobu,
                            refreshPage = a1.refreshPage,
                            friendsRequestEventListener = a1.props.friendsRequestEventListener,
                            robloxEventReceiver = a1.props.robloxEventReceiver,
                            addFriendsPageSearchbarEnabled = a1.props.addFriendsPageSearchbarEnabled,
                            openProfilePeekView = a1.props.openProfilePeekView,
                            openPlayerContextualMenu = if not FFlagFriendsPageAlwaysOpenPPV then
                                a1.props.openPlayerContextualMenu
                            else
                                nil,
                            openAmpUpsell = a1.props.openAmpUpsell,
                            passedNavParams = a1.props.passedNavParams,
                            initialSection = if not FFlagFriendsDeepLinkScrollToCandidates then
                                nil
                            else
                                a1.state.initialSection,
                        },
                    },
                    {
                        navigation = Roact.createElement(
                            Navigator,
                            {navigation = a1.props.navigation}
                        ),
                        BottomInsetBackground = Roact.createElement(BottomInsetBackground),
                    }
                ),
            }
        )
    end)
end

function v1.didMount(a1) -- Line: 155; upvalues: Logger (val)
    Logger:info("FriendsLandingEntryPoint mounted")
end

function v1.willUnmount(a1) -- Line: 159; upvalues: Logger (val)
    Logger:info("FriendsLandingEntryPoint unmounted")

    if a1.props.debug_willUnmount then
        a1.props.debug_willUnmount()
    end
end

return (compose(
    RoactRodux.connect(mapStateToProps, mapDispatchToProps),
    RoactAppExperiment.connectUserLayer(
        {getFStringSocialAddFriendsPageLayer()},
        function(a1, a2) -- Line: 170; upvalues: getFStringSocialAddFriendsPageLayer (val)
            local v1 = a1[getFStringSocialAddFriendsPageLayer()] or {}
            return {addFriendsPageSearchbarEnabled = v1.show_add_friends_page_search_bar}
        end,
        false
    )
)(v1))