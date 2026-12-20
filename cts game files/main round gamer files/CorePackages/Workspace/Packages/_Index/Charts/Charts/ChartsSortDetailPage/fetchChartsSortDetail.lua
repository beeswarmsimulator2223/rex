-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.fetchChartsSortDetail
-- Decompile time: 5.78 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilities.SduiCapabilities
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFields = require(Charts.ChartsPage.ChartsPageScopeFields)
local ChartsPageSession = require(Charts.ChartsPage.ChartsPageSession)
local ChartsSortDetailScopeFields = require(Charts.ChartsSortDetailPage.ChartsSortDetailScopeFields)
local getChartsSortDetailPostUrl = require(Charts.ChartsSortDetailPage.getChartsSortDetailPostUrl)
local getChartsSortDetailPageKey = require(Charts.ChartsSortDetailPage.getChartsSortDetailPageKey)
local buildChartsSortDetailRequest = require(Charts.ChartsSortDetailPage.buildChartsSortDetailRequest)
local FFlagSduiChartsSortDetailGenreFilter = (require(Parent.SharedFlags)).FFlagSduiChartsSortDetailGenreFilter

local function getInheritedFilterSelections()
    -- Line: 30
    -- upvalues: getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    return getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)
end

local function extractNextContentPageToken(a1) -- Line: 34
    local next_content_page_token = a1 and a1.next_content_page_token

    if next_content_page_token and next_content_page_token ~= "" then
        return next_content_page_token
    end

    return nil
end

local function getGenreForRequest(a1)
    -- Line: 47
    -- upvalues: getSduiClientPageScope (val), ChartsSortDetailScopeFields (val)
    -- types: a1: string
    local v1 = getSduiClientPageScope(a1)
    local v2 = v1.get(ChartsSortDetailScopeFields.DesiredGenre)
    local v3 = v1.get(ChartsSortDetailScopeFields.SafeGenre)
    local v4 = false

    if typeof(v2) == "string" then
        v4 = v2 ~= ""
    end

    local v5 = false

    if typeof(v3) == "string" then
        v5 = v3 ~= ""
    end

    if v4 and v2 ~= v3 then
        return v2
    end

    if v5 then
        return v3
    end

    return nil
end

local function getFilterSelectionsWithGenre(a1)
    -- Line: 67
    -- upvalues: getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    -- upvalues: getGenreForRequest (val)
    -- types: a1: string
    local v1 = getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)
    local v2 = getGenreForRequest(a1)

    if v2 == nil then
        return v1
    end

    local v3 = if not v1 then {} else table.clone(v1)
    v3.selectedGenre = v2

    return v3
end

local function resetStickyGenreIfStale(a1)
    -- Line: 81
    -- upvalues: getSduiApiStore (val), getSduiClientPageScope (val), ChartsSortDetailScopeFields (val)
    -- types: a1: string
    local v1
    _, v1 = getSduiApiStore().getData(a1)

    if v1 then
        local v2 = getSduiClientPageScope(a1)
        v2.set(ChartsSortDetailScopeFields.DesiredGenre, nil)
        v2.set(ChartsSortDetailScopeFields.SafeGenre, nil)
    end
end

return function(a1, a2)
    -- Line: 90
    -- upvalues: getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    -- upvalues: getChartsSortDetailPageKey (val), FFlagSduiChartsSortDetailGenreFilter (val), getSduiApiStore (val)
    -- upvalues: ChartsSortDetailScopeFields (val), getChartsSortDetailPostUrl (val), Parent (val)
    -- upvalues: SduiCapabilities (val), buildChartsSortDetailRequest (val), ChartsPageSession (val)
    -- upvalues: getFilterSelectionsWithGenre (val), getSduiTemplateStore (val), SduiResponseType (val)
    -- upvalues: SduiApiStorePostConfigContentType (val)
    -- types: a1: string
    local u14 = getChartsSortDetailPageKey(a1, nil, (getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)))

    if FFlagSduiChartsSortDetailGenreFilter then
        local v1
        _, v1 = getSduiApiStore().getData(u14)

        if v1 then
            local v2 = getSduiClientPageScope(u14)
            v2.set(ChartsSortDetailScopeFields.DesiredGenre, nil)
            v2.set(ChartsSortDetailScopeFields.SafeGenre, nil)
        end
    end

    local u36 = getChartsSortDetailPostUrl()
    local charts_page = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page
    local u46 = SduiCapabilities.buildClientCapabilities()

    local function buildBody(a1_2)
        -- Line: 110
        -- upvalues: buildChartsSortDetailRequest (upval), charts_page (val), a1 (val), ChartsPageSession (upval)
        -- upvalues: FFlagSduiChartsSortDetailGenreFilter (upval), getFilterSelectionsWithGenre (upval), u14 (val)
        -- upvalues: getSduiClientPageScope (upval), ChartsConstants (upval), ChartsPageScopeFields (upval)
        -- upvalues: getSduiTemplateStore (upval), u46 (val)
        -- types: a1_2: string?
        local v1 = buildChartsSortDetailRequest
        local v2 = {sortId = a1, contentPageToken = a1_2, sessionId = ChartsPageSession:Get()}
        local v3 = if not FFlagSduiChartsSortDetailGenreFilter then
            getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)
        else
            getFilterSelectionsWithGenre(u14)
        v2.filterSelections = v3
        v2.cachedRobloxComponentToTemplateId = getSduiTemplateStore().getCachedRobloxComponentToTemplateId("ChartsSortDetail")
        v2.clientCapabilities = u46

        return v1(charts_page, v2)
    end

    ;(getSduiApiStore()).fetchIfNeeded({
        surfaceKey = "ChartsSortDetail",
        enableTemplateCache = true,
        responseType = SduiResponseType.Protobuf,
        url = u36,
        configKey = u14,
        loadTimer = a2,
        apiProto = charts_page.GetChartsSortDetailResponse,
        postConfig = {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = charts_page.GetChartsSortDetailRequest,
            body = buildBody(nil),
        },
        buildNextPageUrl = function(a1) -- Line: 139; upvalues: u36 (val)
            local next_content_page_token = a1 and a1.next_content_page_token

            if if not next_content_page_token then
                nil
            else
                if next_content_page_token == "" then nil else next_content_page_token then
                return u36
            end

            return nil
        end,
        buildNextPagePostBody = function(a1) -- Line: 142; upvalues: buildBody (val)
            local v1
            local next_content_page_token = a1 and a1.next_content_page_token

            if not (if not next_content_page_token then
                nil
            else
                if next_content_page_token == "" then nil else next_content_page_token) then
                return nil
            end

            return buildBody(v1)
        end,
        buildRefreshUrl = function() -- Line: 149; upvalues: u36 (val)
            return u36
        end,
        buildRefreshPostBody = function() -- Line: 153; upvalues: buildBody (val)
            return buildBody(nil)
        end,
    })

    return u14
end