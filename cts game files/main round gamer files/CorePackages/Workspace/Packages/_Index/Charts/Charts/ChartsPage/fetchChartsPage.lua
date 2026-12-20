-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.fetchChartsPage
-- Decompile time: 6.83 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local ChartsPageSession = require(Charts.ChartsPage.ChartsPageSession)
local getChartsPagePostUrl = require(Charts.ChartsPage.getChartsPagePostUrl)
local getChartsPageStreamUrl = require(Charts.ChartsPage.getChartsPageStreamUrl)
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFields = require(Charts.ChartsPage.ChartsPageScopeFields)
local chartsMergeStrategy = require(Charts.ChartsPage.chartsMergeStrategy)
local buildChartsPageRequest = require(Charts.ChartsPage.buildChartsPageRequest)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableTopSongsSort = SharedFlags.FFlagEnableTopSongsSort
local GetFStringTopSongsSortExploreApiPageType = SharedFlags.GetFStringTopSongsSortExploreApiPageType
local FFlagSduiChartsRequestPlaceholders = SharedFlags.FFlagSduiChartsRequestPlaceholders
local FFlagSduiChartsPlaceholderMergeStrategySupport = SharedFlags.FFlagSduiChartsPlaceholderMergeStrategySupport
local FFlagChartsHydrationStreaming = SharedFlags.FFlagChartsHydrationStreaming

local function getCurrentFilterSelections()
    -- Line: 30
    -- upvalues: getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    return getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)
end

local function getCurrentPageType()
    -- Line: 34
    -- upvalues: FFlagEnableTopSongsSort (val), GetFStringTopSongsSortExploreApiPageType (val)
    if FFlagEnableTopSongsSort then
        return (GetFStringTopSongsSortExploreApiPageType())
    end

    return nil
end

local function extractNextFeedPageToken(a1) -- Line: 38
    local input_data, kind, next_page_token, page_entry, value
    local page_entries = a1 and a1.page_entries

    if not page_entries then
        return nil
    end

    local v1 = nil
    local v2 = nil

    for i, j in page_entries, v1, v2 do
        page_entry = j.page_entry

        if page_entry and page_entry.identifier == "charts_feed" then
            input_data = j.input_data
            kind = input_data and input_data.kind
            value = kind and kind.value
            next_page_token = value and value.next_page_token

            if next_page_token and next_page_token ~= "" then
                return next_page_token
            end
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 58
    -- upvalues: ChartsConstants (val), getSduiApiStore (val), ChartsPageSession (val)
    -- upvalues: FFlagChartsHydrationStreaming (val), getChartsPageStreamUrl (val), getChartsPagePostUrl (val)
    -- upvalues: Parent (val), SduiCapabilities (val), buildChartsPageRequest (val), getSduiClientPageScope (val)
    -- upvalues: ChartsPageScopeFields (val), FFlagEnableTopSongsSort (val)
    -- upvalues: GetFStringTopSongsSortExploreApiPageType (val), FFlagSduiChartsRequestPlaceholders (val)
    -- upvalues: getSduiTemplateStore (val), AppPage (val), SduiResponseType (val)
    -- upvalues: FFlagSduiChartsPlaceholderMergeStrategySupport (val), chartsMergeStrategy (val)
    -- upvalues: SduiApiStorePostConfigContentType (val), extractNextFeedPageToken (val)
    -- types: a2: boolean?
    local v1
    local ConfigKey = ChartsConstants.ConfigKey
    local u5 = getSduiApiStore()
    _, v1 = u5.getData(ConfigKey)

    if if a2 then not u5.isInFlight(ConfigKey) else v1 and not u5.isInFlight(ConfigKey) then
        ChartsPageSession:Refresh()
    end

    local u27 = if not FFlagChartsHydrationStreaming then
        getChartsPagePostUrl()
    else
        getChartsPageStreamUrl()
    local charts_page = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page
    local u37 = SduiCapabilities.buildClientCapabilities()

    local function buildBody(a1)
        -- Line: 86
        -- upvalues: buildChartsPageRequest (upval), charts_page (val), ChartsPageSession (upval)
        -- upvalues: getSduiClientPageScope (upval), ChartsConstants (upval), ChartsPageScopeFields (upval)
        -- upvalues: FFlagEnableTopSongsSort (upval), GetFStringTopSongsSortExploreApiPageType (upval)
        -- upvalues: FFlagSduiChartsRequestPlaceholders (upval), FFlagChartsHydrationStreaming (upval)
        -- upvalues: getSduiTemplateStore (upval), AppPage (upval), u37 (val)
        -- types: a1: string?
        return buildChartsPageRequest(
            charts_page,
            {
                feedPageToken = a1,
                sessionId = ChartsPageSession:Get(),
                filterSelections = getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections),
                pageType = if not FFlagEnableTopSongsSort then nil else GetFStringTopSongsSortExploreApiPageType(),
                includePlaceholders = if not FFlagSduiChartsRequestPlaceholders then nil else true,
                hydrationStreamEnabled = if not FFlagChartsHydrationStreaming then nil else true,
                cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.Games),
                clientCapabilities = u37,
            }
        )
    end

    local fetchIfNeeded = u5.fetchIfNeeded

    return fetchIfNeeded(
        {
            enableTemplateCache = true,
            responseType = SduiResponseType.Protobuf,
            url = u27,
            surfaceKey = AppPage.Games,
            configKey = ConfigKey,
            loadTimer = a1,
            apiProto = charts_page.GetChartsPageResponse,
            mergeStrategy = if not FFlagSduiChartsPlaceholderMergeStrategySupport then nil else chartsMergeStrategy,
            postConfig = {
                contentType = SduiApiStorePostConfigContentType.Proto,
                protoMessage = charts_page.GetChartsPageRequest,
                body = buildBody(nil),
            },
            enableStreaming = if not FFlagChartsHydrationStreaming then nil else true,
            allowNoConfigsBuilt = if not FFlagChartsHydrationStreaming then nil else true,
            buildNextPageUrl = function(a1) -- Line: 120; upvalues: extractNextFeedPageToken (upval), u27 (val)
                if extractNextFeedPageToken(a1) then
                    return u27
                end

                return nil
            end,
            buildNextPagePostBody = function(a1) -- Line: 123; upvalues: extractNextFeedPageToken (upval), buildBody (val)
                local v1 = extractNextFeedPageToken(a1)

                if not v1 then
                    return nil
                end

                return buildBody(v1)
            end,
            buildRefreshUrl = function() -- Line: 133; upvalues: u5 (val), ConfigKey (val), ChartsPageSession (upval), u27 (val)
                if not u5.isInFlight(ConfigKey) then
                    ChartsPageSession:Refresh()
                end

                return u27
            end,
            buildRefreshPostBody = function() -- Line: 140; upvalues: buildBody (val)
                return buildBody(nil)
            end,
        },
        a2
    ), ConfigKey
end