-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.fetchSearchResultsPageIfNeeded
-- Decompile time: 5.12 ms

local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local AddSystemInfoToArgs = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local getSearchViewportSize = require(Parent.DiscoveryUtils).getSearchViewportSize
local getSearchResultsPageUrl = require(script.Parent.getSearchResultsPageUrl)
local getSearchResultsPageConfigKey = require(script.Parent.getSearchResultsPageConfigKey)
local FFlagSearchEmphasisViewportSdui = require(SearchResults.Flags.FFlagSearchEmphasisViewportSdui)
local u38 = nil

local function getViewportSnapshot(a1)
    -- Line: 24
    -- upvalues: u38 (ref), getSduiApiStore (val), getSearchViewportSize (val)
    -- types: a1: string
    if u38 == nil then
        u38 = setmetatable(
            {},
            {__mode = "k"}
        )
    end

    local v1 = u38
    local v2 = getSduiApiStore().getData(a1)
    local v3 = v1[v2]

    if v3 ~= nil then
        return v3
    end

    local v4 = getSearchViewportSize()

    if v4 ~= nil then
        v1[v2] = v4
    end

    return v4
end

local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiSearchClientTemplateCache = SharedFlags.FFlagSduiSearchClientTemplateCache
local FFlagSduiSearchGuidedPills = SharedFlags.FFlagSduiSearchGuidedPills
local SduiSearchGuidedPillScope = require(script.Parent.GuidedPill.SduiSearchGuidedPillScope)

local function buildPostBody(a1, a2, a3, a4, a5, a6)
    -- Line: 50
    -- upvalues: SduiSharedUtilities (val), AddSystemInfoToArgs (val), FFlagSearchEmphasisViewportSdui (val)
    -- upvalues: FFlagSduiSearchClientTemplateCache (val), FFlagSduiSearchGuidedPills (val)
    -- upvalues: SduiSearchGuidedPillScope (val)
    -- types: a1: string, a2: string, a3: string, a4: table?, a5: userdata?, a6: string?
    local v1 = {
        searchQuery = a1,
        sessionId = a2,
        globalSessionId = a3,
        clientCapabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities():jsonEncode(),
    }
    AddSystemInfoToArgs(v1)

    if FFlagSearchEmphasisViewportSdui and a5 ~= nil then
        v1.viewportWidth = a5.X
        v1.viewportHeight = a5.Y
    end

    if FFlagSduiSearchClientTemplateCache and a4 ~= nil and next(a4) ~= nil then
        v1.cachedRobloxComponentToTemplateId = a4
    end

    if FFlagSduiSearchGuidedPills and a6 ~= nil then
        local v2 = SduiSearchGuidedPillScope.getSelectedOptionForRequest(a6)

        if v2 ~= nil then
            local v3 = SduiSearchGuidedPillScope.getSuggestionsForRequest(a6)
            local v4 = {selectedOption = v2}
            v4.suggestions = if v3 == nil then nil else if not (#v3 > 0) then nil else v3
            v1.guidedSearchContext = v4
        end
    end

    return v1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 91
    -- upvalues: FFlagSduiSearchClientTemplateCache (val), getSduiTemplateStore (val), AppPage (val)
    -- upvalues: getSearchResultsPageUrl (val), getSearchResultsPageConfigKey (val)
    -- upvalues: FFlagSearchEmphasisViewportSdui (val), getViewportSnapshot (val), Parent (val), getSduiApiStore (val)
    -- upvalues: SduiResponseType (val), SduiSharedUtilities (val), buildPostBody (val)
    -- upvalues: FFlagSduiSearchGuidedPills (val)
    -- types: a1: string, a2: string, a3: string, a5: boolean?
    local v1 = if not FFlagSduiSearchClientTemplateCache then
        nil
    else
        getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage)
    local v2 = getSearchResultsPageUrl(a1, a2, a3)
    local u23 = getSearchResultsPageConfigKey(a2)
    local u29 = nil

    if FFlagSearchEmphasisViewportSdui then
        u29 = getViewportSnapshot(u23)
    end

    local search_results_page = (require(Parent.ServiceContractsProto)).apppageplatform.search.search_results_page
    getSduiApiStore().fetchIfNeeded(
        {
            enableStreaming = true,
            responseType = SduiResponseType.Protobuf,
            url = v2,
            surfaceKey = AppPage.SearchPage,
            configKey = u23,
            loadTimer = a4,
            apiProto = search_results_page.GetSearchResultsPageResponse,
            enableTemplateCache = if not FFlagSduiSearchClientTemplateCache then nil else true,
            mergeStrategy = SduiSharedUtilities.streamingFeedMergeStrategy,
            postConfig = {
                contentType = SduiSharedUtilities.SduiApiStorePostConfigContentType.Json,
                body = buildPostBody(a1, a2, a3, if not FFlagSduiSearchClientTemplateCache then nil else v1, u29, if not FFlagSduiSearchGuidedPills then nil else u23),
            },
            buildRefreshPostBody = if not FFlagSduiSearchGuidedPills then
                nil
            else
                function()
                    -- Line: 138
                    -- upvalues: buildPostBody (upval), a1 (val), a2 (val), a3 (val)
                    -- upvalues: FFlagSduiSearchClientTemplateCache (upval), getSduiTemplateStore (upval)
                    -- upvalues: AppPage (upval), u29 (ref), FFlagSearchEmphasisViewportSdui (upval)
                    -- upvalues: getViewportSnapshot (upval), u23 (val)
                    return (buildPostBody(a1, a2, a3, if not FFlagSduiSearchClientTemplateCache then nil else getSduiTemplateStore().getCachedRobloxComponentToTemplateId(AppPage.SearchPage), u29 or (if not FFlagSearchEmphasisViewportSdui then nil else getViewportSnapshot(u23)), u23))
                end,
        },
        a5
    )
end