-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.fetchHomePage
-- Decompile time: 17.04 ms

local fetchHomePage
local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryAvailability = require(Parent.DiscoveryAvailability)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local LoggingProtocol = require(Parent.LoggingProtocol)
local Promise = require(Parent.Promise)
local SetPageSessionTimestamp = require(Parent.PageSessionRodux).SetPageSessionTimestamp
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiServiceDependenciesStore = SduiCoreSystem.getSduiServiceDependenciesStore
local SduiPoolStore = SduiCoreSystem.SduiPoolStore
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local OneByTwoTileTelemetry = require(Parent.SponsoredTilesTelemetry).OneByTwoTileTelemetry
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local GetStartupStore = require(Parent.StartupStore).GetStartupStore
local HomeConstants = require(Home.HomeConstants)
local HomePageFocusedFetchUtils = require(Home.HomePageFocusedFetchUtils)
local HomePageSession = require(Home.HomePageSession)
local HomeOmniFeedCache = require(Parent.DiscoveryUtils).HomeOmniFeedCache
local SduiHomePageCachePayload = require(Home.SduiHomePageCachePayload)
local getHomePageUrl = require(Home.getHomePageUrl)
local buildHomePageRequest = require(Home.buildHomePageRequest)
local buildHomeFeedStats = require(Home.buildHomeFeedStats)
local measureHomeCollectionLayout = require(Home.measureHomeCollectionLayout)
local writeHomePageSduiPrefetchDescriptor = require(Home.writeHomePageSduiPrefetchDescriptor)
local writeHomePageSduiPrefetchClientCapabilities = require(Home.writeHomePageSduiPrefetchClientCapabilities)
local PrefetchProtocol = require(Parent.PrefetchProtocol).PrefetchProtocol
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableHomePageSduiPrefetch = SharedFlags.FFlagEnableHomePageSduiPrefetch
local FFlagUseSignalsForStartup = SharedFlags.FFlagUseSignalsForStartup
local FFlagHomePageSduiPrefetchExtendedClientCapabilities = SharedFlags.FFlagHomePageSduiPrefetchExtendedClientCapabilities
local FFlagLuaAppSduiHomePageSupport = SharedFlags.FFlagLuaAppSduiHomePageSupport
local FFlagLuaAppSduiHomeFeedStats = SharedFlags.FFlagLuaAppSduiHomeFeedStats
local FFlagLuaAppSduiHomeTtiMilestones = SharedFlags.FFlagLuaAppSduiHomeTtiMilestones
local FFlagLuaAppAddHasOneByTwoFieldSdui = SharedFlags.FFlagLuaAppAddHasOneByTwoFieldSdui
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui = SharedFlags.FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui

local function resolveRequestIntent(a1, a2)
    -- Line: 88
    -- upvalues: HomeConstants (val)
    -- types: a1: string?, a2: boolean?
    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    if a2 then
        return HomeConstants.RequestIntent.ManualRefresh
    end

    return HomeConstants.RequestIntent.LogIn
end

local function createHomePageRequestConfig(a1, a2)
    -- Line: 96
    -- upvalues: SduiResponseType (val), getHomePageUrl (val), AppPage (val), SduiApiStorePostConfigContentType (val)
    -- upvalues: buildHomePageRequest (val), getSduiTemplateStore (val)
    -- types: a1: table, a2: table
    local homeApi = a1.homeApi
    return {
        enableTemplateCache = true,
        enableStreaming = false,
        allowNoConfigsBuilt = true,
        responseType = SduiResponseType.Protobuf,
        url = getHomePageUrl(),
        surfaceKey = AppPage.Home,
        configKey = a2.configKey,
        loadTimer = a1.pageTimer,
        apiProto = homeApi.HomePageResponse,
        postConfig = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = homeApi.HomePageRequest,
            body = buildHomePageRequest(
                homeApi,
                {
                    sessionId = a2.sessionId,
                    topicIds = a2.topicIds,
                    requestIntent = a1.requestIntent,
                    contextualFeatures = a1.contextualFeatures,
                    cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.Home),
                    clientCapabilities = a1.clientCapabilities,
                    collectionLayout = a1.collectionLayout,
                }
            ),
        },
    }
end

local function readRequestId(a1) -- Line: 133
    local request_id = if type(a1) ~= "table" then nil else a1.request_id

    if request_id ~= nil and request_id ~= "" then
        return request_id
    end

    return nil
end

local function hasOneByTwoInResponse(a1) -- Line: 138
    local content_pools, input_data, items, layout, v1, v2, v3, v4, v5, value

    if type(a1) ~= "table" then
        return false
    end

    local page_entries = a1.page_entries or {}
    local v6 = nil
    local v7 = nil

    for i, j in page_entries, v6, v7 do
        input_data = j.input_data
        value = if not input_data then
            nil
        else
            if not input_data.kind then nil else input_data.kind.value
        content_pools = if not value then nil else value.content_pools

        if content_pools then
            v1 = nil
            v2 = nil

            for k, n in content_pools, v1, v2 do
                items = n.items or {}
                v3 = nil
                v4 = nil

                for m, i5 in items, v3, v4 do
                    layout = i5.layout
                    v5 = if not layout then nil else layout.col_span or 1

                    if layout and layout.row_span == 2 and v5 == 1 then
                        return true
                    end
                end
            end
        end
    end

    return false
end

local function readFriendRecommendations(a1) -- Line: 162; upvalues: FriendRecommendations (val)
    local hydration_data = if type(a1) ~= "table" then nil else a1.hydration_data
    local friend_recommendation = if type(hydration_data) ~= "table" then
        nil
    else
        hydration_data.friend_recommendation

    if type(friend_recommendation) == "table" then
        return (FriendRecommendations.mapFromProto(friend_recommendation))
    end

    return {}
end

local u111 = nil

local function registerOneByTwoTileFunnelListener()
    -- Line: 172
    -- upvalues: u111 (ref), SduiPoolStore (val), HomeConstants (val), OneByTwoTileTelemetry (val)
    u111 = SduiPoolStore.getSduiPoolStore(HomeConstants.ConfigKey)
    u111.setOneByTwoTileFunnelListener({
        onPlaced = OneByTwoTileTelemetry.logOneByTwoTilePlaced,
        onSkipped = OneByTwoTileTelemetry.logOneByTwoTileSkipped,
    })
end

local function logOneByTwoTileResponseReceivedFromDecodedResponse(a1)
    -- Line: 180
    -- upvalues: SduiCoreSystem (val), OneByTwoTileTelemetry (val)
    local content_pools, input_data

    if type(a1) ~= "table" then
        return
    end

    local page_entries = a1.page_entries or {}
    local v1 = nil
    local v2 = nil

    for i, j in page_entries, v1, v2 do
        input_data = j.input_data
            and j.input_data.kind and j.input_data.kind.value
        content_pools = input_data and input_data.content_pools

        if content_pools then
            for k, n in SduiCoreSystem.getOneByTwoTileFlowIdsFromPools(content_pools) do
                OneByTwoTileTelemetry.logOneByTwoTileResponseReceived({
                    componentType = "OneByTwoTile",
                    isSdui = true,
                    oneByTwoTileFlowId = n.oneByTwoTileFlowId,
                    contentType = n.contentType,
                    adId = n.adId,
                    alignmentType = n.alignmentType,
                })
            end
        end
    end
end

local function commitHomeSession(a1, a2)
    -- Line: 212
    -- upvalues: HomePageSession (val), getSduiServiceDependenciesStore (val), AppPage (val)
    -- upvalues: SetPageSessionTimestamp (val)
    local request_id = if type(a2) ~= "table" then nil else a2.request_id

    if not HomePageSession:Commit(if request_id == nil then nil else if request_id == "" then nil else request_id) then
        return
    end

    local v1 = getSduiServiceDependenciesStore().getDependencies(AppPage.Home)
    assert(v1, "dependencies is nil")
    v1.dispatch(SetPageSessionTimestamp(AppPage.Home))
end

local function setHomePageDataSource(a1) -- Line: 222; upvalues: DiscoveryAvailability (val); types: a1: string
    DiscoveryAvailability.Signals.getCacheStore().setHomePageDataSource(a1)
end

local function isServingCachedHomePage() -- Line: 226; upvalues: DiscoveryAvailability (val)
    return DiscoveryAvailability.Signals.getCacheStore().getHomePageDataSource(false) == "Cache"
end

local u117 = 0
local u118 = nil
local u119 = nil

local function setHomePageDataStatuses(a1)
    -- Line: 236
    -- upvalues: FFlagUseSignalsForStartup (val), GetStartupStore (val), getSduiServiceDependenciesStore (val)
    -- upvalues: AppPage (val)
    -- types: a1: string
    if FFlagUseSignalsForStartup then
        GetStartupStore(false).setHomePageDataStatus(a1)
        GetStartupStore(false).setFetchHomePageDataStatusAll(a1)

        return
    end

    local v1 = getSduiServiceDependenciesStore().getDependencies(AppPage.Home)

    if v1 == nil then
        return
    end

    v1.dispatch({type = "SetHomePageDataStatus", status = a1})
    v1.dispatch({type = "SetFetchHomePageDataStatusAll", status = a1})
end

function fetchHomePage(a1, a2)
    -- Line: 250
    -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (val), u111 (ref), SduiPoolStore (val)
    -- upvalues: HomeConstants (val), OneByTwoTileTelemetry (val), getSduiApiStore (val)
    -- upvalues: FFlagLuaAppSduiHomeTtiMilestones (val), u117 (ref), u118 (ref), LoggingProtocol (val)
    -- upvalues: setHomePageDataStatuses (val), RetrievalStatus (val), FFlagEnableHomePageSduiPrefetch (val)
    -- upvalues: HomePageSession (val), PrefetchProtocol (val), u119 (ref), Parent (val), SduiCapabilities (val)
    -- upvalues: measureHomeCollectionLayout (val), HomePageFocusedFetchUtils (val), Promise (val)
    -- upvalues: createHomePageRequestConfig (val), SduiSharedUtilities (val), FFlagLuaAppSduiHomePageSupport (val)
    -- upvalues: FriendRecommendations (val), readFriendRecommendations (val), commitHomeSession (val)
    -- upvalues: FFlagLuaAppSduiHomeFeedStats (val), SduiLogger (val), buildHomeFeedStats (val), AppPage (val)
    -- upvalues: FFlagLuaAppAddHasOneByTwoFieldSdui (val), hasOneByTwoInResponse (val)
    -- upvalues: logOneByTwoTileResponseReceivedFromDecodedResponse (val), SduiErrors (val), SduiParseHelpers (val)
    -- upvalues: SduiHomePageCachePayload (val), HomeOmniFeedCache (val), DiscoveryAvailability (val)
    -- upvalues: FFlagHomePageSduiPrefetchExtendedClientCapabilities (val)
    -- upvalues: writeHomePageSduiPrefetchClientCapabilities (val), writeHomePageSduiPrefetchDescriptor (val)
    -- upvalues: fetchHomePage (val)
    -- types: a2: table?
    local v1

    if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
        u111 = SduiPoolStore.getSduiPoolStore(HomeConstants.ConfigKey)
        u111.setOneByTwoTileFunnelListener({
            onPlaced = OneByTwoTileTelemetry.logOneByTwoTilePlaced,
            onSkipped = OneByTwoTileTelemetry.logOneByTwoTileSkipped,
        })
    end

    local ConfigKey = HomeConstants.ConfigKey
    local v2 = getSduiApiStore()
    local forceRefresh = if not a2 then nil else a2.forceRefresh
    local contextualFeatures = if not a2 then nil else a2.contextualFeatures
    local requestIntent = if not a2 then nil else a2.requestIntent
    local ManualRefresh = if typeof(requestIntent) ~= "string" then
        if not forceRefresh then
            HomeConstants.RequestIntent.LogIn
        else
            HomeConstants.RequestIntent.ManualRefresh
    else
        if requestIntent == "" then
            if not forceRefresh then
                HomeConstants.RequestIntent.LogIn
            else
                HomeConstants.RequestIntent.ManualRefresh
        else
            requestIntent
    local focusedRefresh = if not a2 then nil else a2.focusedRefresh
    _, v1 = v2.getData(ConfigKey)
    local v3 = if forceRefresh then
        not v2.isInFlight(ConfigKey) and not focusedRefresh
    else
        v1 and not v2.isInFlight(ConfigKey) and not focusedRefresh
    local v4 = FFlagLuaAppSduiHomeTtiMilestones

    if v4 then
        v4 = false

        if a2 ~= nil then
            v4 = false

            if a2.logLaunchTtiMilestones == true then
                v4 = v3
            end
        end
    end

    local u91 = nil

    if FFlagLuaAppSduiHomeTtiMilestones and v4 then
        u117 = u117 + 1
        u91 = u117
        u118 = u91

        LoggingProtocol.default:logEventOnce("fetch_homepage_data_begin")
    end

    if v3 then
        setHomePageDataStatuses(RetrievalStatus.Fetching)

        local v5 = false

        if FFlagEnableHomePageSduiPrefetch and HomePageSession:GetCommitted() == nil then
            local v6 = PrefetchProtocol.default:popPendingPrefetchGuid()

            if v6 ~= nil then
                v5 = HomePageSession:Adopt(v6)
            end
        end

        if not v5 then
            HomePageSession:Refresh()
        end
    end

    if FFlagLuaAppSduiHomeTtiMilestones and v4 then
        u119 = HomePageSession:Get()
    end

    local home_page = require(Parent.ServiceContractsProto).apppageplatform.home.home_page
    local u143 = SduiCapabilities.getEnabledCapabilityNumbersWithoutExtendedMarker()
    local u146 = SduiCapabilities.buildClientCapabilities()
    local v7 = if not focusedRefresh then nil else HomePageFocusedFetchUtils.register(focusedRefresh)

    if focusedRefresh and v7 == nil then
        return (Promise.resolve(false)), ConfigKey
    end

    local u225 = if not FFlagLuaAppSduiHomeTtiMilestones then nil else HomePageSession:Get()
    local v8 = {configKey = ConfigKey}
    local v9 = if not FFlagLuaAppSduiHomeTtiMilestones then HomePageSession:Get() else u225
    v8.sessionId = v9
    v8.topicIds = if not focusedRefresh then nil else {focusedRefresh.topicId}
    local v10 = createHomePageRequestConfig(
        {
            pageTimer = a1,
            homeApi = home_page,
            requestIntent = ManualRefresh,
            contextualFeatures = contextualFeatures,
            clientCapabilities = u146,
            collectionLayout = if not FFlagEnableHomePageSduiPrefetch then nil else measureHomeCollectionLayout(),
        },
        v8
    )
    v10.mergeStrategy = SduiSharedUtilities.streamingFeedMergeStrategy

    if v7 then
        HomePageFocusedFetchUtils.applyToRequestConfig(v10, v7)
    end

    if v7 == nil then
        function v10.onSuccess(a1, a2)
            -- Line: 337
            -- upvalues: FFlagLuaAppSduiHomePageSupport (upval), FriendRecommendations (upval)
            -- upvalues: readFriendRecommendations (upval), commitHomeSession (upval)
            -- upvalues: FFlagLuaAppSduiHomeFeedStats (upval), SduiLogger (upval), buildHomeFeedStats (upval)
            -- upvalues: AppPage (upval), FFlagLuaAppAddHasOneByTwoFieldSdui (upval), hasOneByTwoInResponse (upval)
            -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui (upval)
            -- upvalues: logOneByTwoTileResponseReceivedFromDecodedResponse (upval), SduiErrors (upval)
            -- upvalues: SduiParseHelpers (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval)
            -- upvalues: FFlagLuaAppSduiHomeTtiMilestones (upval), u118 (upval), u119 (upval), u225 (val)
            -- upvalues: LoggingProtocol (upval), SduiHomePageCachePayload (upval), HomeOmniFeedCache (upval)
            -- upvalues: DiscoveryAvailability (upval), FFlagEnableHomePageSduiPrefetch (upval)
            -- upvalues: FFlagHomePageSduiPrefetchExtendedClientCapabilities (upval)
            -- upvalues: writeHomePageSduiPrefetchClientCapabilities (upval), u146 (val)
            -- upvalues: writeHomePageSduiPrefetchDescriptor (upval), u143 (val)
            if FFlagLuaAppSduiHomePageSupport then
                FriendRecommendations.getStore().replaceFriendRecommendations((readFriendRecommendations(a2)))
            end

            commitHomeSession(a1, a2)

            if FFlagLuaAppSduiHomeFeedStats then
                local reportSduiV2FeedStats = SduiLogger.reportSduiV2FeedStats
                local v1 = buildHomeFeedStats(a2)
                local Home = AppPage.Home
                local request_id = if type(a2) ~= "table" then nil else a2.request_id
                local v2 = if not FFlagLuaAppAddHasOneByTwoFieldSdui then nil else hasOneByTwoInResponse(a2)

                reportSduiV2FeedStats(v1, Home, if request_id == nil then nil else if request_id == "" then nil else request_id, nil, v2)
            end

            if FFlagLuaAppEnableOneByTwoTileFunnelTelemetrySdui then
                local success, err = pcall(function()
                    -- Line: 353
                    -- upvalues: logOneByTwoTileResponseReceivedFromDecodedResponse (upval), a2 (val)
                    logOneByTwoTileResponseReceivedFromDecodedResponse(a2)
                    return nil
                end)

                if not success then
                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.CodeError,
                        {
                            name = "OneByTwoTileResponseReceived",
                            message = SduiParseHelpers.stringifyValue(err),
                        },
                        AppPage.Home
                    )
                end
            end

            setHomePageDataStatuses(RetrievalStatus.Done)

            if FFlagLuaAppSduiHomeTtiMilestones and u118 ~= nil and u119 == u225 then
                u118 = nil
                u119 = nil

                LoggingProtocol.default:logEventOnce("fetch_homepage_data_end")
            end

            if a2 then
                task.defer(function()
                    -- Line: 375
                    -- upvalues: SduiHomePageCachePayload (upval), a2 (val), HomeOmniFeedCache (upval)
                    local v1 = SduiHomePageCachePayload.buildSduiHomePageCachePayload(a2)

                    if v1 then
                        HomeOmniFeedCache.cacheSduiHomePageData(SduiHomePageCachePayload.serializeSduiHomePageCache(v1))
                    end
                end)

                DiscoveryAvailability.Signals.getCacheStore().setHomePageDataSource("API")
            end

            if FFlagEnableHomePageSduiPrefetch then
                if FFlagHomePageSduiPrefetchExtendedClientCapabilities then
                    writeHomePageSduiPrefetchClientCapabilities(u146)
                    return
                end

                writeHomePageSduiPrefetchDescriptor(u143)
            end
        end

        v10.recoverFromError = {
            getDecodedResponse = function() -- Line: 394; upvalues: SduiHomePageCachePayload (upval), HomeOmniFeedCache (upval)
                return SduiHomePageCachePayload.deserializeSduiHomePageCache(HomeOmniFeedCache.getCachedSduiHomePageData())
            end,
            onApplied = function()
                -- Line: 399
                -- upvalues: DiscoveryAvailability (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval)
                -- upvalues: FFlagLuaAppSduiHomeTtiMilestones (upval), u118 (upval), u119 (upval), u225 (val)
                -- upvalues: LoggingProtocol (upval)
                DiscoveryAvailability.Signals.getCacheStore().setHomePageDataSource("Cache")
                setHomePageDataStatuses(RetrievalStatus.Done)

                if FFlagLuaAppSduiHomeTtiMilestones and u118 ~= nil and u119 == u225 then
                    u118 = nil
                    u119 = nil

                    LoggingProtocol.default:logEventOnce("fetch_homepage_data_end")
                end
            end,
        }

        function v10.refresh(a1) -- Line: 420; upvalues: fetchHomePage (upval), contextualFeatures (val)
            return (fetchHomePage(
                a1,
                {forceRefresh = true, contextualFeatures = contextualFeatures}
            ))
        end
    end

    local v11 = v2.fetchIfNeeded(v10, if not v7 then forceRefresh else true)

    if FFlagLuaAppSduiHomeTtiMilestones and u91 ~= nil and v11 then
        v11 = v11:andThen(function(a1) -- Line: 431; upvalues: u118 (upval), u91 (ref), u119 (upval)
            task.defer(function() -- Line: 433; upvalues: u118 (upval), u91 (upval), u119 (upval)
                if u118 == u91 then
                    u118 = nil
                    u119 = nil
                end
            end)
            return a1
        end)
    end

    if v7 then
        return (HomePageFocusedFetchUtils.resolve(v11, v7)), ConfigKey
    end

    if v11 then
        v11 = v11:catch(function(a1)
            -- Line: 448
            -- upvalues: FFlagLuaAppSduiHomeTtiMilestones (upval), u91 (ref), u118 (upval), u119 (upval)
            -- upvalues: DiscoveryAvailability (upval), setHomePageDataStatuses (upval), RetrievalStatus (upval)
            if FFlagLuaAppSduiHomeTtiMilestones and u91 ~= nil and u118 == u91 then
                u118 = nil
                u119 = nil
            end

            if not (DiscoveryAvailability.Signals.getCacheStore().getHomePageDataSource(false)
                == "Cache") then
                setHomePageDataStatuses(RetrievalStatus.Failed)
            end
        end)
    end

    return v11, ConfigKey
end

return fetchHomePage