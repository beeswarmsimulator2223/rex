-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.createSduiApiStore
-- Decompile time: 156.63 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local Promise = require(Parent.Promise)

require(Parent.HttpClient)

local DataHydration = require(Parent.DataHydration)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver
local getLocalPlayerUserId = DataHydration.DataHydrationUtils.getLocalPlayerUserId
local SduiIntegrationTypes = require(SduiSharedUtilities.SduiIntegrationTypes)
local SduiRequestConcurrencyPolicy = SduiIntegrationTypes.SduiRequestConcurrencyPolicy
local SduiRequestStatus = SduiIntegrationTypes.SduiRequestStatus

require(SduiSharedUtilities.SduiLoadTimer)

local SduiProtobufResponseHelpers = require(SduiSharedUtilities.SduiProtobufResponseHelpers)
local makeProtoResponseDecoder = SduiProtobufResponseHelpers.makeProtoResponseDecoder
local makeProtobufJsonResponseDecoder = SduiProtobufResponseHelpers.makeProtobufJsonResponseDecoder
local SduiResponseType = SduiIntegrationTypes.SduiResponseType
local handleSduiApiResponse = require(SduiSharedUtilities.handleSduiApiResponse)
local SduiPageAnalytics = require(SduiSharedUtilities.SduiPageAnalytics)
local SduiApiStorePostConfig = require(SduiSharedUtilities.SduiApiStorePostConfig)

require(SduiSharedUtilities.SduiApiRequestConfig)

local createSduiStreamingResponseHandler = require(SduiSharedUtilities.createSduiStreamingResponseHandler)
local SduiRetryPolicy = require(SduiSharedUtilities.SduiRetryPolicy)
local sendSduiHttpRequest = require(SduiSharedUtilities.sendSduiHttpRequest)
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier
local FFlagSduiDismissPromptAction = require(Parent.SharedFlags).FFlagSduiDismissPromptAction
local FFlagPromptsEdpOpenReplaceOnFetch = require(Parent.SharedFlags).FFlagPromptsEdpOpenReplaceOnFetch
local FFlagSduiApiStoreUpdateInputData = require(Parent.SharedFlags).FFlagSduiApiStoreUpdateInputData
local FFlagSduiRequestCounters = require(SduiSharedUtilities.Flags.FFlagSduiRequestCounters)
local FFlagSduiFreshInputDataSignalOnRebuild = require(Parent.SharedFlags).FFlagSduiFreshInputDataSignalOnRebuild
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagSduiStreamingRefreshReplacesInputData = require(Parent.SharedFlags).FFlagSduiStreamingRefreshReplacesInputData
local FFlagLuaAppSduiSearchAutocomplete = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocomplete
local FFlagLuaAppEnableSduiApiStoreInFlightFix = require(Parent.SharedFlags).FFlagLuaAppEnableSduiApiStoreInFlightFix
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local u127 = game:DefineFastInt("SduiPageRequestPriority", 1)
local resolveSduiCacheEntry = require(SduiSharedUtilities.resolveSduiCacheEntry)
local accumulateSduiCacheSubEntries = require(SduiSharedUtilities.accumulateSduiCacheSubEntries)

local function shouldApplyResponse(a1, a2) -- Line: 62; types: a2: function?
    local v1

    if a2 == nil then
        v1 = true

        if a1.isResponseCurrent ~= nil then
            v1 = a1.isResponseCurrent()
        end
    else
        v1 = a2()

        if v1 then
            v1 = true

            if a1.isResponseCurrent ~= nil then
                v1 = a1.isResponseCurrent()
            end
        end
    end

    return v1
end

local function checkAndReportStaleResponse(a1, a2, a3) -- Line: 67; upvalues: SduiPageAnalytics (val)
    if a1.isCurrentRequest(a2.accountPlayerId, a2.accountGeneration) then
        return false
    end

    SduiPageAnalytics.sendStaleResponseDiscarded(a2.surfaceKey, if not a2.enableStreaming then "buffered" else "streaming", a3)

    return true
end

local function getSduiRequestEndpointForCounters(a1) -- Line: 84; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = string.match(string.gsub(a1, "^%a[%w+.%-]*://", ""), "^[^?#]*")

        if v1 ~= nil and v1 ~= "" then
            local v2, v3 = string.match(v1, "^([^/]*)(.*)$")
            local v4 = {}

            for i in string.gmatch(v3, "[^/]+") do
                table.insert(v4, if string.match(i, "^%d+$") == nil then i else "{id}")
            end

            return (("%*/%*"):format(v2, (table.concat(v4, "/"))))
        end

        return "unknown"
    end

    return "unknown"
end

return function(a1)
    -- Line: 106
    -- upvalues: createDataCache (val), FFlagDataHydrationAccountReset (val), FFlagLuaAppEnableSduiHomePage (val)
    -- upvalues: FFlagSduiReleaseSearchResultsPageState (val), Signals (val), Promise (val)
    -- upvalues: FFlagSduiRequestCounters (val), getSduiRequestEndpointForCounters (val), SduiResponseType (val)
    -- upvalues: makeProtobufJsonResponseDecoder (val), makeProtoResponseDecoder (val)
    -- upvalues: FFlagSduiStreamingRefreshReplacesInputData (val), handleSduiApiResponse (val)
    -- upvalues: SduiProtobufResponseHelpers (val), FFlagSduiFreshInputDataSignalOnRebuild (val)
    -- upvalues: FFlagSduiAllowNoConfigsBuilt (val), SduiLogger (val), SduiErrors (val), SduiParseHelpers (val)
    -- upvalues: SduiRequestStatus (val), createSduiStreamingResponseHandler (val)
    -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (val), SduiPageAnalytics (val)
    -- upvalues: FFlagLuaAppSduiSearchAutocomplete (val), accumulateSduiCacheSubEntries (val)
    -- upvalues: FFlagLuaAppEnableSduiApiStoreInFlightFix (val), FFlagPromptsEdpOpenReplaceOnFetch (val), Cryo (val)
    -- upvalues: SduiApiStorePostConfig (val), SduiRetryPolicy (val), u127 (val), sendSduiHttpRequest (val)
    -- upvalues: createDataResolver (val), SduiRequestConcurrencyPolicy (val), getLocalPlayerUserId (val)
    -- upvalues: resolveSduiCacheEntry (val), FFlagSduiAlwaysCacheWithIdentifier (val)
    -- upvalues: FFlagSduiDismissPromptAction (val), FFlagSduiApiStoreUpdateInputData (val)
    -- types: a1: table?
    local v1
    local u11 = createDataCache(
        nil,
        nil,
        if not FFlagDataHydrationAccountReset then nil else {observeLocalUser = false}
    )
    local u12 = {}
    local u15 = if not FFlagLuaAppEnableSduiHomePage then nil else {}
    local u16 = {}
    local u17 = {}

    local function completeActiveRequest(a1, a2, a3, a4, a5)
        -- Line: 123
        -- upvalues: u17 (ref), u12 (ref)
        -- types: a1: string, a2: boolean, a5: boolean?
        local v1 = u17[a1]

        if v1 then
            u17[a1] = nil

            if not a2 then
                v1.reject(a3)
            else
                v1.resolve(a3)
            end
        end

        if a2 and a5 ~= false then
            local v2 = u12[a1]

            if v2 and v2.onSuccess then
                v2.onSuccess(a3, a4)
            end
        end
    end

    local u21 = {}
    local u22 = nil

    local function getInputDataSignals(a1) -- Line: 173; upvalues: u21 (ref), Signals (upval); types: a1: string
        local v1 = u21[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            u21[a1] = {get = v2, set = v3}
        end

        return v1
    end

    local u26 = if not FFlagSduiReleaseSearchResultsPageState then nil else {}

    local function registerInputDataSignalKey(a1, a2)
        -- Line: 192
        -- upvalues: u26 (ref)
        -- types: a1: string, a2: string
        local v1 = u26

        if v1 == nil then
            return
        end

        local v2 = v1[a1]

        if v2 == nil then
            v1[a1] = {}
        end

        v2[a2] = true
    end

    local function createGetInputDataSignalsForRequest(a1)
        -- Line: 205
        -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u26 (ref), u21 (ref), Signals (upval)
        -- types: a1: string
        return function(a1_2)
            -- Line: 206
            -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), a1 (val), u26 (upval), u21 (upval)
            -- upvalues: Signals (upval)
            -- types: a1_2: string
            local v1, v2

            if FFlagSduiReleaseSearchResultsPageState then
                v1 = u26

                if v1 ~= nil then
                    v2 = v1[a1]

                    if v2 == nil then
                        v1[a1] = {}
                    end

                    v2[a1_2] = true
                end
            end

            local v3 = u21[a1_2]

            if v3 == nil then
                v1, v2 = Signals.createSignal(nil)
                u21[a1_2] = {get = v1, set = v2}
            end

            return v3
        end
    end

    local u31 = {}

    local function getInputDataSignalsGeneration(a1)
        -- Line: 223
        -- upvalues: u31 (val), Signals (upval)
        -- types: a1: string
        local v1 = u31[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(0)
            u31[a1] = {get = v2, set = v3}
        end

        return v1
    end

    local function bumpInputDataSignalsGeneration(a1)
        -- Line: 236
        -- upvalues: u31 (val), Signals (upval)
        -- types: a1: string
        local v1 = u31[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(0)
            u31[a1] = {get = v2, set = v3}
        end

        v1.set(function(a1) -- Line: 237; types: a1: number
            return a1 + 1
        end)
    end

    local function setInputDataSignals(a1, a2, a3)
        -- Line: 245
        -- upvalues: u21 (ref), FFlagSduiReleaseSearchResultsPageState (upval), u26 (ref), u31 (val), Signals (upval)
        -- types: a1: string, a2: string, a3: table
        local v1, v2, v3
        u21[a2] = a3

        if FFlagSduiReleaseSearchResultsPageState then
            v1 = u26

            if v1 ~= nil then
                v2 = v1[a1]

                if v2 == nil then
                    v1[a1] = {}
                end

                v2[a2] = true
            end
        end

        v1 = u31[a2]

        if v1 == nil then
            v2, v3 = Signals.createSignal(0)
            u31[a2] = {get = v2, set = v3}
        end

        v1.set(function(a1) -- Line: 237; types: a1: number
            return a1 + 1
        end)

        if a2 ~= a1 then
            v1 = u31[a1]

            if v1 == nil then
                v2, v3 = Signals.createSignal(0)
                u31[a1] = {get = v2, set = v3}
            end

            v1.set(function(a1) -- Line: 237; types: a1: number
                return a1 + 1
            end)
        end
    end

    local u35 = nil

    local function fetchFunction(a1_2, a2, a3, a4)
        -- Line: 268
        -- upvalues: FFlagLuaAppEnableSduiHomePage (upval), u12 (ref), Promise (upval)
        -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u16 (ref), completeActiveRequest (val)
        -- upvalues: FFlagSduiRequestCounters (upval), getSduiRequestEndpointForCounters (upval)
        -- upvalues: SduiResponseType (upval), makeProtobufJsonResponseDecoder (upval), makeProtoResponseDecoder (upval)
        -- upvalues: FFlagSduiStreamingRefreshReplacesInputData (upval), handleSduiApiResponse (upval)
        -- upvalues: SduiProtobufResponseHelpers (upval), u26 (ref), u21 (ref), Signals (upval)
        -- upvalues: getInputDataSignals (val), FFlagSduiFreshInputDataSignalOnRebuild (upval)
        -- upvalues: setInputDataSignals (val), FFlagSduiAllowNoConfigsBuilt (upval), SduiLogger (upval)
        -- upvalues: SduiErrors (upval), SduiParseHelpers (upval), u35 (ref), SduiRequestStatus (upval)
        -- upvalues: createSduiStreamingResponseHandler (upval), FFlagHomePageRefetchOnDataHydrationAccountReset (upval)
        -- upvalues: u22 (ref), SduiPageAnalytics (upval), FFlagLuaAppSduiSearchAutocomplete (upval)
        -- upvalues: accumulateSduiCacheSubEntries (upval), u11 (val), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval)
        -- upvalues: u17 (ref), FFlagPromptsEdpOpenReplaceOnFetch (upval), Cryo (upval), SduiApiStorePostConfig (upval)
        -- upvalues: SduiRetryPolicy (upval), a1 (val), u127 (upval), sendSduiHttpRequest (upval)
        -- types: a1_2: string, a4: function?
        local u6 = FFlagLuaAppEnableSduiHomePage

        if u6 then
            u6 = a3 ~= nil
        end

        local u14 = if not FFlagLuaAppEnableSduiHomePage then
            u12[a1_2]
        else
            if not u6 then u12[a1_2] else a3

        if not u14 then
            return Promise.reject("No request config for key", a1_2)
        end

        local u27 = nil

        if FFlagSduiReleaseSearchResultsPageState and not u6 then
            u27 = {released = false}
            u16[a1_2] = u27
        end

        local u32 = completeActiveRequest

        if FFlagLuaAppEnableSduiHomePage and u6 then
            function u32(a1, a2, a3, a4) -- Line: 293; upvalues: u14 (val)
                if a2 and u14.onSuccess then
                    u14.onSuccess(a3, a4)
                end
            end
        end

        local url = u14.url
        local u40 = if not FFlagSduiRequestCounters then "" else getSduiRequestEndpointForCounters(url)
        local loadTimer = u14.loadTimer

        loadTimer.logUiRequestSent()

        local v1 = u14.responseType == SduiResponseType.ProtobufJson
        local postConfig = u14.postConfig
        local enableStreaming = u14.enableStreaming
        local u63 = if not v1 then
            makeProtoResponseDecoder(u14.apiProto)
        else
            makeProtobufJsonResponseDecoder(u14.apiProto)
        local enableInputDataMerge = nil

        if FFlagSduiStreamingRefreshReplacesInputData then
            enableInputDataMerge = u14.enableInputDataMerge
        end

        local function processSduiResponse(a1)
            -- Line: 322
            -- upvalues: u14 (val), a2 (val), FFlagLuaAppEnableSduiHomePage (upval)
            -- upvalues: FFlagSduiStreamingRefreshReplacesInputData (upval), enableInputDataMerge (ref)
            -- upvalues: enableStreaming (val), handleSduiApiResponse (upval), loadTimer (val), u63 (val)
            -- upvalues: SduiProtobufResponseHelpers (upval), FFlagSduiReleaseSearchResultsPageState (upval), a1_2 (val)
            -- upvalues: u26 (upval), u21 (upval), Signals (upval), getInputDataSignals (upval)
            -- upvalues: FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (upval)
            -- upvalues: FFlagSduiAllowNoConfigsBuilt (upval)
            local v1
            local isPaginated = u14.isPaginated and a2.data(false) ~= nil
            local v2 = nil

            if FFlagLuaAppEnableSduiHomePage or FFlagSduiStreamingRefreshReplacesInputData then
                v2 = if enableInputDataMerge == nil then
                    enableStreaming or u14.enableInputDataMerge or nil
                else
                    enableInputDataMerge
            end

            local v3 = handleSduiApiResponse
            local v4 = {
                response = a1,
                loadTimer = loadTimer,
                surfaceKey = u14.surfaceKey,
                configCacheKey = u14.configKey,
                decodeResponse = u63,
                parseHydrationDataFromResponse = SduiProtobufResponseHelpers.parseHydrationDataFromResponse,
            }
            local parseTemplateEntriesFromResponse = u14.parseTemplateEntriesFromResponse
                or SduiProtobufResponseHelpers.parseTemplateEntriesFromResponse
            v4.parseTemplateEntriesFromResponse = parseTemplateEntriesFromResponse
            local parsePageEntriesFromResponse = u14.parsePageEntriesFromResponse
                or SduiProtobufResponseHelpers.parsePageEntriesFromResponse
            v4.parsePageEntriesFromResponse = parsePageEntriesFromResponse
            local parseLocalizedLiteralsFromResponse = u14.parseLocalizedLiteralsFromResponse
                or SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse
            v4.parseLocalizedLiteralsFromResponse = parseLocalizedLiteralsFromResponse

            if not FFlagSduiReleaseSearchResultsPageState then
                v1 = getInputDataSignals
            else
                local u53 = a1_2

                function v1(a1)
                    -- Line: 206
                    -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u53 (val), u26 (upval), u21 (upval)
                    -- upvalues: Signals (upval)
                    -- types: a1: string
                    local v1, v2

                    if FFlagSduiReleaseSearchResultsPageState then
                        v1 = u26

                        if v1 ~= nil then
                            v2 = v1[u53]

                            if v2 == nil then
                                v1[u53] = {}
                            end

                            v2[a1] = true
                        end
                    end

                    local v3 = u21[a1]

                    if v3 == nil then
                        v1, v2 = Signals.createSignal(nil)
                        u21[a1] = {get = v1, set = v2}
                    end

                    return v3
                end
            end

            v4.getInputDataSignalsForRequest = v1
            v4.setInputDataSignalsForRequest = if not FFlagSduiFreshInputDataSignalOnRebuild then
                nil
            else
                setInputDataSignals
            v4.enableStreamingMerge = enableStreaming
            v4.enableInputDataMerge = v2
            v4.paginateResponse = isPaginated
            v4.buildNextPageUrl = u14.buildNextPageUrl
            v4.buildNextPagePostBody = u14.buildNextPagePostBody
            v4.allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then
                nil
            else
                u14.allowNoConfigsBuilt
            v4.mergeStrategy = u14.mergeStrategy
            v4.cacheSingleEntryWithIdentifier = if not FFlagLuaAppEnableSduiHomePage then
                nil
            else
                u14.cacheSingleEntryWithIdentifier
            v4.enableTemplateCache = u14.enableTemplateCache
            v3, v4 = v3(v4)

            if FFlagSduiStreamingRefreshReplacesInputData then
                enableInputDataMerge = nil
            end

            return v3, v4
        end

        local function u96(a1)
            -- Line: 370
            -- upvalues: u14 (val), a2 (val), SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval)
            -- upvalues: u35 (upval), a1_2 (val), loadTimer (val), SduiRequestStatus (upval)
            local recoverFromError = u14.recoverFromError

            if recoverFromError == nil then
                return nil
            end

            local v1 = a2.data(false)

            if type(v1) == "table" and next(v1) ~= nil then
                return v1
            end

            local function reportUnusable(a1)
                -- Line: 381
                -- upvalues: SduiLogger (upval), SduiErrors (upval), u14 (upval)
                -- types: a1: string
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToApplyFallbackResponse,
                    {message = a1, name = u14.surfaceKey},
                    u14.surfaceKey
                )
            end

            local success, err = pcall(recoverFromError.getDecodedResponse, a1)

            if not success then
                local v2 = ("recovery errored: %*"):format((SduiParseHelpers.stringifyValue(err)))
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToApplyFallbackResponse,
                    {message = v2, name = u14.surfaceKey},
                    u14.surfaceKey
                )

                return nil
            end

            if err == nil then
                return nil
            end

            local v3 = u35
            local v4 = {
                surfaceKey = u14.surfaceKey,
                configKey = a1_2,
                decodedResponse = err,
                loadTimer = loadTimer,
                apiProto = u14.apiProto,
                requestConfig = u14,
            }
            local success_2, err_2 = pcall(v3, v4)

            if not success_2 then
                v4 = ("recovery errored: %*"):format((SduiParseHelpers.stringifyValue(err_2)))
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToApplyFallbackResponse,
                    {message = v4, name = u14.surfaceKey},
                    u14.surfaceKey
                )

                return nil
            end

            v4 = a2.data(false)

            if type(v4) == "table" and next(v4) ~= nil then
                loadTimer.updateRequestStatus(SduiRequestStatus.LoadedFromCache)

                if recoverFromError.onApplied ~= nil then
                    recoverFromError.onApplied()
                end

                return v4
            end

            SduiLogger.reportError(
                SduiErrors.SduiErrorType.FailedToApplyFallbackResponse,
                {message = "recovery built no configs", name = u14.surfaceKey},
                u14.surfaceKey
            )

            return nil
        end

        local u97 = nil
        local u119 = if not enableStreaming then
            nil
        else
            createSduiStreamingResponseHandler({
                configKey = a1_2,
                loadTimer = loadTimer,
                processFrame = function(a1)
                    -- Line: 429
                    -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u27 (ref)
                    -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), u22 (upval), u14 (val)
                    -- upvalues: SduiPageAnalytics (upval), a2 (val), FFlagLuaAppEnableSduiHomePage (upval)
                    -- upvalues: FFlagLuaAppSduiSearchAutocomplete (upval), a4 (val), processSduiResponse (val)
                    -- upvalues: u97 (ref), accumulateSduiCacheSubEntries (upval), u11 (upval), a1_2 (val)
                    -- types: a1: string
                    local err, success, v1, v2, v3

                    if FFlagSduiReleaseSearchResultsPageState and u27 and u27.released then
                        return true, nil
                    end

                    if FFlagHomePageRefetchOnDataHydrationAccountReset then
                        v2 = u14

                        if not u22.isCurrentRequest(v2.accountPlayerId, v2.accountGeneration) then
                            v3 = if not v2.enableStreaming then "buffered" else "streaming"
                            SduiPageAnalytics.sendStaleResponseDiscarded(v2.surfaceKey, v3, "streamFrame")

                            v1 = true
                        else
                            v1 = false
                        end

                        if v1 then
                            return true, a2.data(false)
                        end
                    end

                    if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                        success, err, v2 = pcall(
                            processSduiResponse,
                            {
                                statusCode = 200,
                                responseBody = buffer.fromstring(a1),
                                stats = {},
                            }
                        )

                        if not success then
                            return false, err
                        end

                        u97 = v2
                        v3 = accumulateSduiCacheSubEntries(err, a2.data(false))

                        u11.updateItems({[a1_2] = v3})

                        return true, v3
                    end

                    local v4 = u14

                    if a4 == nil then
                        v1 = true

                        if v4.isResponseCurrent ~= nil then
                            v1 = v4.isResponseCurrent()
                        end
                    else
                        v1 = a4()

                        if v1 then
                            v1 = true

                            if v4.isResponseCurrent ~= nil then
                                v1 = v4.isResponseCurrent()
                            end
                        end
                    end

                    if not v1 then
                        return true, a2.data(false)
                    end

                    success, err, v2 = pcall(
                        processSduiResponse,
                        {statusCode = 200, responseBody = buffer.fromstring(a1), stats = {}}
                    )

                    if not success then
                        return false, err
                    end

                    u97 = v2
                    v3 = accumulateSduiCacheSubEntries(err, a2.data(false))

                    u11.updateItems({[a1_2] = v3})

                    return true, v3
                end,
            })

        local function createRequestPromise(a1)
            -- Line: 463
            -- upvalues: Promise (upval), FFlagSduiRequestCounters (upval), SduiPageAnalytics (upval), u14 (val)
            -- upvalues: u40 (val), u96 (val), FFlagLuaAppEnableSduiHomePage (upval), u32 (ref)
            -- upvalues: completeActiveRequest (upval), a1_2 (val)
            -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), u22 (upval)
            -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u27 (ref), loadTimer (val), u6 (val)
            -- upvalues: u16 (upval), SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval), a4 (val)
            -- upvalues: FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), u17 (upval), u119 (val), u97 (ref)
            -- upvalues: SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval), processSduiResponse (val)
            -- upvalues: url (val), a2 (val), FFlagPromptsEdpOpenReplaceOnFetch (upval), Cryo (upval)
            -- types: a1: function
            return Promise.new(function(a1_3, a2_2, a3)
                -- Line: 466
                -- upvalues: FFlagSduiRequestCounters (upval), SduiPageAnalytics (upval), u14 (upval), u40 (upval)
                -- upvalues: u96 (upval), FFlagLuaAppEnableSduiHomePage (upval), u32 (upval)
                -- upvalues: completeActiveRequest (upval), a1_2 (upval), a1 (val)
                -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), u22 (upval)
                -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u27 (upval), loadTimer (upval), u6 (upval)
                -- upvalues: u16 (upval), SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval)
                -- upvalues: a4 (upval), FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), u17 (upval), u119 (upval)
                -- upvalues: u97 (upval), SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval)
                -- upvalues: processSduiResponse (upval), url (upval), a2 (upval)
                -- upvalues: FFlagPromptsEdpOpenReplaceOnFetch (upval), Cryo (upval)
                local u3 = a1_3
                local u4 = a1_3
                local u5 = nil
                local u6_2 = nil

                if FFlagSduiRequestCounters then
                    local u8 = a1_3
                    local u9 = a2_2

                    function a1_3(a1)
                        -- Line: 476
                        -- upvalues: SduiPageAnalytics (upval), u14 (upval), u40 (upval), u5 (ref), u6_2 (ref), u8 (val)
                        SduiPageAnalytics.sendRequestOutcomeCounter(u14.surfaceKey, u40, "success", u5, u6_2)
                        return u8(a1)
                    end

                    function a2_2(a1)
                        -- Line: 486
                        -- upvalues: SduiPageAnalytics (upval), u14 (upval), u40 (upval), u5 (ref), u6_2 (ref), u9 (val)
                        SduiPageAnalytics.sendRequestOutcomeCounter(u14.surfaceKey, u40, "failure", u5, u6_2)
                        return u9(a1)
                    end
                end

                local function u12(a1, a2)
                    -- Line: 498
                    -- upvalues: u96 (upval), FFlagSduiRequestCounters (upval), SduiPageAnalytics (upval), u14 (upval)
                    -- upvalues: u40 (upval), u5 (ref), u6_2 (ref), u4 (val), FFlagLuaAppEnableSduiHomePage (upval)
                    -- upvalues: u32 (upval), completeActiveRequest (upval), a1_2 (upval), a2_2 (ref)
                    local v1 = u96(a1)

                    if v1 == nil then
                        (if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, false, a1)
                        return a2_2(if a2 == nil then a1 else a2)
                    end

                    if FFlagSduiRequestCounters then
                        SduiPageAnalytics.sendRequestOutcomeCounter(u14.surfaceKey, u40, "failure", u5, u6_2)
                    end

                    u4(v1)

                    return (if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, false, a1)
                end

                local v1 = a1(function(a1, a2_2)
                    -- Line: 527
                    -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), u22 (upval), u14 (upval)
                    -- upvalues: SduiPageAnalytics (upval), u3 (val), FFlagSduiReleaseSearchResultsPageState (upval)
                    -- upvalues: u27 (upval), loadTimer (upval), FFlagLuaAppEnableSduiHomePage (upval), u6 (upval)
                    -- upvalues: u16 (upval), a1_2 (upval), FFlagSduiRequestCounters (upval), u5 (ref), u6_2 (ref)
                    -- upvalues: SduiRequestStatus (upval), FFlagLuaAppSduiSearchAutocomplete (upval), a4 (upval)
                    -- upvalues: FFlagLuaAppEnableSduiApiStoreInFlightFix (upval), u17 (upval), a1_3 (ref), u12 (val)
                    -- upvalues: u119 (upval), u32 (upval), completeActiveRequest (upval), u97 (upval)
                    -- upvalues: SduiParseHelpers (upval), SduiLogger (upval), SduiErrors (upval)
                    -- upvalues: processSduiResponse (upval), url (upval), a2 (upval)
                    -- upvalues: FFlagPromptsEdpOpenReplaceOnFetch (upval), Cryo (upval)
                    local err, responseBody, success, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13

                    if FFlagHomePageRefetchOnDataHydrationAccountReset then
                        v8 = u14

                        if not u22.isCurrentRequest(v8.accountPlayerId, v8.accountGeneration) then
                            v9 = if not v8.enableStreaming then "buffered" else "streaming"
                            SduiPageAnalytics.sendStaleResponseDiscarded(v8.surfaceKey, v9, "response")

                            v7 = true
                        else
                            v7 = false
                        end

                        if v7 then
                            return u3(nil)
                        end
                    end

                    if FFlagSduiReleaseSearchResultsPageState and u27 and u27.released then
                        return u3(nil)
                    end

                    loadTimer.logUiResponseReceived()

                    if not FFlagLuaAppEnableSduiHomePage or not u6 then
                        if not FFlagSduiReleaseSearchResultsPageState then
                            u16[a1_2] = false
                        elseif u27 and u16[a1_2] == u27 then
                            u16[a1_2] = nil
                        end
                    end

                    SduiPageAnalytics.sendPageStatusEvent(u14.surfaceKey, a2_2.statusCode, a2_2.httpError)

                    if FFlagSduiRequestCounters then
                        u5 = a2_2.statusCode
                        u6_2 = a2_2.httpError
                    end

                    if not a1 then
                        if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                            return u12(a2_2)
                        end

                        local v14 = u14
                        v8 = a4

                        if v8 == nil then
                            v7 = true

                            if v14.isResponseCurrent ~= nil then
                                v7 = v14.isResponseCurrent()
                            end
                        else
                            v7 = v8()

                            if v7 then
                                v7 = true

                                if v14.isResponseCurrent ~= nil then
                                    v7 = v14.isResponseCurrent()
                                end
                            end
                        end

                        if not v7 then
                            if FFlagLuaAppEnableSduiApiStoreInFlightFix then
                                if not u6 then
                                    v7 = a1_2
                                    v14 = u17[v7]

                                    if v14 then
                                        u17[v7] = nil
                                        v14.resolve(nil)
                                    end
                                end
                            elseif FFlagLuaAppSduiSearchAutocomplete and not u6 then
                                v7 = a1_2
                                v14 = u17[v7]

                                if v14 then
                                    u17[v7] = nil
                                    v14.resolve(nil)
                                end
                            end

                            return a1_3(nil)
                        end

                        return u12(a2_2)
                    end

                    local statusCode = a2_2.statusCode
                    local httpError = a2_2.httpError
                    v8 = if not statusCode then nil else tonumber(statusCode)
                    v9 = a2_2.wasTransportFailure == true

                    if v8 and v8 >= 400 then
                        loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

                        if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                            return u12(a2_2)
                        end

                        v11 = u14
                        v12 = a4

                        if v12 == nil then
                            v10 = true

                            if v11.isResponseCurrent ~= nil then
                                v10 = v11.isResponseCurrent()
                            end
                        else
                            v10 = v12()

                            if v10 then
                                v10 = true

                                if v11.isResponseCurrent ~= nil then
                                    v10 = v11.isResponseCurrent()
                                end
                            end
                        end

                        if v10 then
                            return u12(a2_2)
                        end

                        if FFlagLuaAppEnableSduiApiStoreInFlightFix then
                            if not u6 then
                                v10 = a1_2
                                v11 = u17[v10]

                                if v11 then
                                    u17[v10] = nil
                                    v11.resolve(nil)
                                end
                            end
                        elseif FFlagLuaAppSduiSearchAutocomplete and not u6 then
                            v10 = a1_2
                            v11 = u17[v10]

                            if v11 then
                                u17[v10] = nil
                                v11.resolve(nil)
                            end
                        end

                        return a1_3(nil)
                    end

                    if httpError and httpError ~= Enum.HttpError.OK then
                        loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

                        if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                            return u12(a2_2)
                        end

                        v11 = u14
                        v12 = a4

                        if v12 == nil then
                            v10 = true

                            if v11.isResponseCurrent ~= nil then
                                v10 = v11.isResponseCurrent()
                            end
                        else
                            v10 = v12()

                            if v10 then
                                v10 = true

                                if v11.isResponseCurrent ~= nil then
                                    v10 = v11.isResponseCurrent()
                                end
                            end
                        end

                        if v10 then
                            return u12(a2_2)
                        end

                        if FFlagLuaAppEnableSduiApiStoreInFlightFix then
                            if not u6 then
                                v10 = a1_2
                                v11 = u17[v10]

                                if v11 then
                                    u17[v10] = nil
                                    v11.resolve(nil)
                                end
                            end
                        elseif FFlagLuaAppSduiSearchAutocomplete and not u6 then
                            v10 = a1_2
                            v11 = u17[v10]

                            if v11 then
                                u17[v10] = nil
                                v11.resolve(nil)
                            end
                        end

                        return a1_3(nil)
                    end

                    if v9 then
                        loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

                        if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                            return u12(a2_2)
                        end

                        v11 = u14
                        v12 = a4

                        if v12 == nil then
                            v10 = true

                            if v11.isResponseCurrent ~= nil then
                                v10 = v11.isResponseCurrent()
                            end
                        else
                            v10 = v12()

                            if v10 then
                                v10 = true

                                if v11.isResponseCurrent ~= nil then
                                    v10 = v11.isResponseCurrent()
                                end
                            end
                        end

                        if v10 then
                            return u12(a2_2)
                        end

                        if FFlagLuaAppEnableSduiApiStoreInFlightFix then
                            if not u6 then
                                v10 = a1_2
                                v11 = u17[v10]

                                if v11 then
                                    u17[v10] = nil
                                    v11.resolve(nil)
                                end
                            end
                        elseif FFlagLuaAppSduiSearchAutocomplete and not u6 then
                            v10 = a1_2
                            v11 = u17[v10]

                            if v11 then
                                u17[v10] = nil
                                v11.resolve(nil)
                            end
                        end

                        return a1_3(nil)
                    end

                    loadTimer.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)

                    if not FFlagLuaAppEnableSduiHomePage and not FFlagLuaAppSduiSearchAutocomplete then
                        responseBody = a2_2.responseBody
                        SduiPageAnalytics.sendPagePayloadSizeEvent(u14.surfaceKey, responseBody)

                        if u119 then
                            v11 = u119.finalize(responseBody)

                            if v11.ok then
                                (if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, true, v11.value, u97)
                                return a1_3(v11.value)
                            end

                            v12 = SduiParseHelpers.stringifyValue(v11.value)
                            SduiLogger.reportError(
                                SduiErrors.SduiErrorType.FailedToFetchPage,
                                {message = v12, name = u14.surfaceKey},
                                u14.surfaceKey
                            )

                            loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

                            return u12(v11.value)
                        end

                        success, err, v13 = pcall(processSduiResponse, a2_2)

                        if not success then
                            v1 = SduiParseHelpers.stringifyValue(err)
                            SduiLogger.reportError(
                                SduiErrors.SduiErrorType.FailedToFetchPage,
                                {
                                    message = ("handleSduiApiResponse not successful for %* err %*"):format(url, v1),
                                    name = u14.surfaceKey,
                                },
                                u14.surfaceKey
                            )

                            return u12(err, a2)
                        end

                        v1 = {}

                        if not FFlagPromptsEdpOpenReplaceOnFetch then
                            if next(err) then
                                v2 = a2.data(false)
                                v3 = nil
                                v4 = nil

                                for i, j in err, v3, v4 do
                                    v5 = v2 and v2[i]
                                    v6 = if not v5 then j else Cryo.Dictionary.join(v5, j)
                                    v1[i] = v6
                                end
                            elseif u14.clearOnEmptyResponse and u14.configKey then
                                v1[u14.configKey] = {}
                            end
                        elseif u14.replaceOnFetch then
                            v2 = a2.data(false)

                            for m, i5 in err do
                                v1[m] = i5
                            end

                            if v2 then
                                for i6 in v2 do
                                    if err[i6] == nil then
                                        v1[i6] = Cryo.None
                                    end
                                end
                            end
                        elseif next(err) then
                            v2 = a2.data(false)
                            v3 = nil
                            v4 = nil

                            for k, n in err, v3, v4 do
                                v5 = v2 and v2[k]
                                v6 = if not v5 then n else Cryo.Dictionary.join(v5, n)
                                v1[k] = v6
                            end
                        elseif u14.clearOnEmptyResponse and u14.configKey then
                            v1[u14.configKey] = {}
                        end

                        ;(if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, true, v1, v13)

                        return a1_3(v1)
                    end

                    v11 = u14
                    v12 = a4

                    if v12 == nil then
                        v10 = true

                        if v11.isResponseCurrent ~= nil then
                            v10 = v11.isResponseCurrent()
                        end
                    else
                        v10 = v12()

                        if v10 then
                            v10 = true

                            if v11.isResponseCurrent ~= nil then
                                v10 = v11.isResponseCurrent()
                            end
                        end
                    end

                    if not v10 then
                        if FFlagLuaAppEnableSduiApiStoreInFlightFix then
                            if not u6 then
                                v10 = a1_2
                                v11 = u17[v10]

                                if v11 then
                                    u17[v10] = nil
                                    v11.resolve(nil)
                                end
                            end
                        elseif FFlagLuaAppSduiSearchAutocomplete and not u6 then
                            v10 = a1_2
                            v11 = u17[v10]

                            if v11 then
                                u17[v10] = nil
                                v11.resolve(nil)
                            end
                        end

                        return a1_3(nil)
                    end

                    responseBody = a2_2.responseBody
                    SduiPageAnalytics.sendPagePayloadSizeEvent(u14.surfaceKey, responseBody)

                    if u119 then
                        v11 = u119.finalize(responseBody)

                        if v11.ok then
                            (if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, true, v11.value, u97)
                            return a1_3(v11.value)
                        end

                        v12 = SduiParseHelpers.stringifyValue(v11.value)
                        SduiLogger.reportError(
                            SduiErrors.SduiErrorType.FailedToFetchPage,
                            {message = v12, name = u14.surfaceKey},
                            u14.surfaceKey
                        )

                        loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

                        return u12(v11.value)
                    end

                    success, err, v13 = pcall(processSduiResponse, a2_2)

                    if not success then
                        v1 = SduiParseHelpers.stringifyValue(err)
                        SduiLogger.reportError(
                            SduiErrors.SduiErrorType.FailedToFetchPage,
                            {
                                message = ("handleSduiApiResponse not successful for %* err %*"):format(url, v1),
                                name = u14.surfaceKey,
                            },
                            u14.surfaceKey
                        )

                        return u12(err, a2)
                    end

                    v1 = {}

                    if not FFlagPromptsEdpOpenReplaceOnFetch then
                        if next(err) then
                            v2 = a2.data(false)
                            v3 = nil
                            v4 = nil

                            for i7, i8 in err, v3, v4 do
                                v5 = v2 and v2[i7]
                                v6 = if not v5 then i8 else Cryo.Dictionary.join(v5, i8)
                                v1[i7] = v6
                            end
                        elseif u14.clearOnEmptyResponse and u14.configKey then
                            v1[u14.configKey] = {}
                        end
                    elseif u14.replaceOnFetch then
                        v2 = a2.data(false)

                        for i11, i12 in err do
                            v1[i11] = i12
                        end

                        if v2 then
                            for i13 in v2 do
                                if err[i13] == nil then
                                    v1[i13] = Cryo.None
                                end
                            end
                        end
                    elseif next(err) then
                        v2 = a2.data(false)
                        v3 = nil
                        v4 = nil

                        for i9, i10 in err, v3, v4 do
                            v5 = v2 and v2[i9]
                            v6 = if not v5 then i10 else Cryo.Dictionary.join(v5, i10)
                            v1[i9] = v6
                        end
                    elseif u14.clearOnEmptyResponse and u14.configKey then
                        v1[u14.configKey] = {}
                    end

                    ;(if not FFlagLuaAppEnableSduiHomePage then completeActiveRequest else u32)(a1_2, true, v1, v13)

                    return a1_3(v1)
                end)

                if v1 ~= nil then
                    a3(v1)
                end
            end)
        end

        local v2 = if not postConfig then
            nil
        else
            SduiApiStorePostConfig.getBodyFromPostConfig(postConfig)
        local v3 = if not postConfig then
            nil
        else
            SduiApiStorePostConfig.getContentTypeHeaderFromPostConfig(postConfig)
        local v4 = SduiRetryPolicy.resolve(u14.retry)

        if FFlagSduiRequestCounters and v4 ~= nil then
            local onRetry = v4.onRetry
            v4 = Cryo.Dictionary.join(
                v4,
                {
                    onRetry = function(a1)
                        -- Line: 707
                        -- upvalues: onRetry (val), SduiPageAnalytics (upval), u14 (val), u40 (val)
                        -- types: a1: number
                        if onRetry ~= nil then
                            onRetry(a1)
                        end

                        SduiPageAnalytics.sendRequestRetryCounter(u14.surfaceKey, u40, a1)
                    end,
                }
            )
        end

        local requestDeadlineSec = if not a1 then
            SduiRetryPolicy.getRequestDeadlineSec()
        else
            if not a1.requestDeadlineSec then
                SduiRetryPolicy.getRequestDeadlineSec()
            else
                a1.requestDeadlineSec
        local u198 = {
            url = url,
            method = if not postConfig then "GET" else "POST",
            body = v2,
            contentType = v3,
        }
        u198.accept = if not v1 then "application/x-protobuf" else "application/json"
        u198.analyticsKey = u14.surfaceKey
        u198.priority = u127
        u198.retry = v4
        u198.deadlineSec = requestDeadlineSec
        u198.network = a1 and a1.network or nil
        u198.delivery = if not u119 then
            {mode = "buffered"}
        else
            {mode = "streaming", onMessage = u119.handleChunk}

        return (createRequestPromise(function(a1) -- Line: 733; upvalues: sendSduiHttpRequest (upval), u198 (val)
            local u3 = sendSduiHttpRequest(u198)
            u3:andThen(
                function(a1_2) -- Line: 735; upvalues: a1 (val)
                    a1(true, a1_2)
                end,
                function(a1_2) -- Line: 737; upvalues: a1 (val)
                    if typeof(a1_2) ~= "table" then
                        a1(false, a1_2)
                        return
                    end

                    if a1_2.statusCode == nil and a1_2.httpError == nil then
                        a1(false, a1_2)
                        return
                    end

                    a1(true, a1_2)
                end
            )

            return function() -- Line: 748; upvalues: u3 (val)
                u3:cancel()
            end
        end))
    end

    u22 = createDataResolver({
        queueProcessDelaySec = 0,
        supportsMultiGet = false,
        cache = u11,
        fetchFn = fetchFunction,
        requestTimeoutSec = SduiRetryPolicy.getFetchTimeoutSec(),
        onBeforeClear = if not FFlagHomePageRefetchOnDataHydrationAccountReset then
            nil
        else
            function()
                -- Line: 763
                -- upvalues: u17 (ref), u16 (ref), u12 (ref), u15 (ref), u21 (ref)
                -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u26 (ref)
                local v1 = u17
                u17 = {}
                u16 = {}
                u12 = {}

                if u15 ~= nil then
                    u15 = {}
                end

                u21 = {}

                if FFlagSduiReleaseSearchResultsPageState then
                    u26 = {}
                end

                for i, j in v1 do
                    j.resolve(nil)
                end
            end,
    })

    local function fetchIfNeeded(a1, a2)
        -- Line: 786
        -- upvalues: SduiResponseType (upval), FFlagLuaAppEnableSduiHomePage (upval)
        -- upvalues: SduiRequestConcurrencyPolicy (upval), FFlagHomePageRefetchOnDataHydrationAccountReset (upval)
        -- upvalues: u22 (ref), getLocalPlayerUserId (upval), u15 (ref), fetchFunction (val), SduiPageAnalytics (upval)
        -- upvalues: u11 (val), u12 (ref), u17 (ref), Promise (upval)
        -- types: a2: boolean?
        local v1

        if a1.responseType == nil then
            a1.responseType = SduiResponseType.Protobuf
        end

        local configKey = a1.configKey

        if not configKey then
            configKey = a1.url
        end

        local v2 = FFlagLuaAppEnableSduiHomePage
            and a1.concurrencyPolicy == SduiRequestConcurrencyPolicy.LatestWins
        a1.configKey = configKey

        a1.loadTimer.logUiRequestQueued()

        if FFlagHomePageRefetchOnDataHydrationAccountReset then
            a1.accountGeneration = u22.getAccountGeneration(false)
            a1.accountPlayerId = getLocalPlayerUserId()
        end

        if FFlagLuaAppEnableSduiHomePage and v2 then
            local u34 = a1.concurrencyKey or configKey
            local u35 = u15
            local u38 = (u35[u34] or 0) + 1
            u35[u34] = u38

            return (fetchFunction(
                configKey,
                u22.getCachedItem(configKey),
                a1,
                function() -- Line: 809; upvalues: u35 (val), u34 (val), u38 (val)
                    return u35[u34] == u38
                end
            )):andThen(function(a1_2)
                -- Line: 811
                -- upvalues: FFlagHomePageRefetchOnDataHydrationAccountReset (upval), u22 (upval), a1 (val)
                -- upvalues: SduiPageAnalytics (upval), u11 (upval), configKey (val)
                if FFlagHomePageRefetchOnDataHydrationAccountReset and a1_2 ~= nil then
                    local v1
                    local v2 = a1

                    if not u22.isCurrentRequest(v2.accountPlayerId, v2.accountGeneration) then
                        local v3 = if not v2.enableStreaming then "buffered" else "streaming"
                        SduiPageAnalytics.sendStaleResponseDiscarded(v2.surfaceKey, v3, "cacheCommit")

                        v1 = true
                    else
                        v1 = false
                    end

                    if v1 then
                        return nil
                    end
                end

                if a1_2 ~= nil and not a1.enableInputDataMerge then
                    u11.updateItems({[configKey] = a1_2})
                end

                return a1_2
            end)
        end

        u12[configKey] = a1
        _, v1 = u22.getAndFetchItem(
            configKey,
            if not a2 then
                nil
            else
                function() -- Line: 830
                    return true
                end,
            a1.staleTimeSec
        )

        if not v1 then
            return Promise.resolve()
        end

        if not u17[configKey] then
            local u75 = nil
            local u76 = nil
            local v3 = Promise.new(function(a1, a2) -- Line: 840; upvalues: u75 (ref), u76 (ref)
                u75 = a1
                u76 = a2
            end)

            v3:catch(function(a1) -- Line: 844
            end)

            u17[configKey] = {promise = v3, resolve = u75, reject = u76}
        end

        return u17[configKey].promise
    end

    function u35(a1)
        -- Line: 1052
        -- upvalues: u12 (ref), SduiResponseType (upval), u22 (ref), handleSduiApiResponse (upval)
        -- upvalues: SduiProtobufResponseHelpers (upval), FFlagSduiReleaseSearchResultsPageState (upval), u26 (ref)
        -- upvalues: u21 (ref), Signals (upval), getInputDataSignals (val)
        -- upvalues: FFlagSduiFreshInputDataSignalOnRebuild (upval), setInputDataSignals (val)
        -- upvalues: FFlagSduiAllowNoConfigsBuilt (upval), SduiLogger (upval), SduiErrors (upval)
        -- upvalues: SduiParseHelpers (upval), u11 (val), accumulateSduiCacheSubEntries (upval)
        -- types: a1: table
        local configKey = a1.configKey
        local loadTimer = a1.loadTimer

        if a1.requestConfig == nil then
            loadTimer.logUiRequestQueued()

            u12[configKey] = {
                url = ("inline://%*"):format(configKey),
                surfaceKey = a1.surfaceKey,
                configKey = configKey,
                loadTimer = loadTimer,
                apiProto = a1.apiProto,
                responseType = SduiResponseType.Protobuf,
            }
        else
            u12[configKey] = a1.requestConfig
        end

        local requestConfig = a1.requestConfig
        local v1 = u22.getCachedItem(configKey).data(false)
        local success, err = pcall(function()
            -- Line: 1087
            -- upvalues: handleSduiApiResponse (upval), a1 (val), loadTimer (val), configKey (val)
            -- upvalues: SduiProtobufResponseHelpers (upval), requestConfig (val)
            -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u26 (upval), u21 (upval), Signals (upval)
            -- upvalues: getInputDataSignals (upval), FFlagSduiFreshInputDataSignalOnRebuild (upval)
            -- upvalues: setInputDataSignals (upval), FFlagSduiAllowNoConfigsBuilt (upval)
            local v1 = handleSduiApiResponse
            local v2 = {paginateResponse = false, cacheSingleEntryWithIdentifier = true}
            local v3 = {statusCode = 200, responseBody = a1.decodedResponse, stats = {}}
            v2.response = v3
            v2.loadTimer = loadTimer
            v2.surfaceKey = a1.surfaceKey
            v2.configCacheKey = configKey

            function v2.decodeResponse(a1) -- Line: 1097
                return a1
            end

            v2.parseHydrationDataFromResponse = SduiProtobufResponseHelpers.parseHydrationDataFromResponse
            local parseTemplateEntriesFromResponse = not (requestConfig == nil)
                and requestConfig.parseTemplateEntriesFromResponse
                or SduiProtobufResponseHelpers.parseTemplateEntriesFromResponse
            v2.parseTemplateEntriesFromResponse = parseTemplateEntriesFromResponse
            local parsePageEntriesFromResponse = not (requestConfig == nil)
                and requestConfig.parsePageEntriesFromResponse
                or SduiProtobufResponseHelpers.parsePageEntriesFromResponse
            v2.parsePageEntriesFromResponse = parsePageEntriesFromResponse
            local parseLocalizedLiteralsFromResponse = not (requestConfig == nil)
                and requestConfig.parseLocalizedLiteralsFromResponse
                or SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse
            v2.parseLocalizedLiteralsFromResponse = parseLocalizedLiteralsFromResponse

            if not FFlagSduiReleaseSearchResultsPageState then
                v3 = getInputDataSignals
            else
                local u41 = configKey

                function v3(a1)
                    -- Line: 206
                    -- upvalues: FFlagSduiReleaseSearchResultsPageState (upval), u41 (val), u26 (upval), u21 (upval)
                    -- upvalues: Signals (upval)
                    -- types: a1: string
                    local v1, v2

                    if FFlagSduiReleaseSearchResultsPageState then
                        v1 = u26

                        if v1 ~= nil then
                            v2 = v1[u41]

                            if v2 == nil then
                                v1[u41] = {}
                            end

                            v2[a1] = true
                        end
                    end

                    local v3 = u21[a1]

                    if v3 == nil then
                        v1, v2 = Signals.createSignal(nil)
                        u21[a1] = {get = v1, set = v2}
                    end

                    return v3
                end
            end

            v2.getInputDataSignalsForRequest = v3
            v2.setInputDataSignalsForRequest = if not FFlagSduiFreshInputDataSignalOnRebuild then
                nil
            else
                setInputDataSignals
            v2.allowNoConfigsBuilt = if requestConfig == nil then
                nil
            else
                if not FFlagSduiAllowNoConfigsBuilt then nil else requestConfig.allowNoConfigsBuilt
            v2.mergeStrategy = if requestConfig == nil then nil else requestConfig.mergeStrategy
            v2.enableTemplateCache = if requestConfig == nil then nil else requestConfig.enableTemplateCache

            return v1(v2)
        end)

        if not success then
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.FailedToFetchPage,
                {
                    message = ("seedFromDecodedResponse failed for %*: %*"):format(configKey, (SduiParseHelpers.stringifyValue(err))),
                    name = a1.surfaceKey,
                },
                a1.surfaceKey
            )

            error(err)
        end

        if a1.replace then
            u11.replaceItems({[configKey] = err})
            return
        end

        u11.updateItems({[configKey] = accumulateSduiCacheSubEntries(err, v1)})
    end

    return {
        fetchIfNeeded = fetchIfNeeded,
        releaseConfigKey = if not FFlagSduiReleaseSearchResultsPageState then
            nil
        else
            function(a1)
                -- Line: 1201
                -- upvalues: u26 (ref), u21 (ref), u31 (val), u12 (ref), u16 (ref), u17 (ref), u22 (ref)
                -- types: a1: string
                if a1 == "" then
                    return
                end

                local v1 = u26
                local v2 = if not v1 then nil else v1[a1]

                if v2 ~= nil then
                    for i in v2 do
                        u21[i] = nil
                        u31[i] = nil
                    end
                end

                if v1 ~= nil then
                    v1[a1] = nil
                end

                u12[a1] = nil
                local v3 = u16[a1]

                if v3 then
                    v3.released = true
                    u16[a1] = nil
                end

                local v4 = u17[a1]
                u17[a1] = nil

                if v4 then
                    v4.resolve(nil)
                end

                u22.releaseItem(a1)
            end,
        isInFlight = function(a1)
            -- Line: 152
            -- upvalues: u17 (ref), FFlagSduiReleaseSearchResultsPageState (upval), u16 (ref)
            -- types: a1: string
            if u17[a1] ~= nil then
                return true
            end

            if not FFlagSduiReleaseSearchResultsPageState then
                return u16[a1] == true
            end

            local v1 = u16[a1]
            local v2 = false

            if v1 ~= nil then
                v2 = not v1.released
            end

            return v2
        end,
        clearConfigEntries = function(a1) -- Line: 1190; upvalues: u11 (val); types: a1: string
            if typeof(a1) == "string" and a1 ~= "" then
                u11.replaceItems({[a1] = {}})
            end
        end,
        dismissEntry = if not FFlagSduiDismissPromptAction then
            nil
        else
            function(a1) -- Line: 1152; upvalues: u12 (ref), u22 (ref), u11 (val); types: a1: string
                local v1 = {}

                if typeof(a1) == "string" and a1 ~= "" then
                    local v2, v3, v4, v5, v6
                    local v7 = nil
                    local v8 = nil

                    for i in u12, v7, v8 do
                        v4 = u22.getCachedItem(i).data(false)

                        if v4 then
                            v5 = false
                            v6 = {}
                            v2 = nil
                            v3 = nil

                            for j, k in v4, v2, v3 do
                                if not k or k.category == nil or k.title ~= a1 then
                                    v6[j] = k
                                else
                                    v5 = true
                                end
                            end

                            if v5 then
                                u11.replaceItems({[i] = v6})
                                table.insert(v1, i)
                            end
                        end
                    end

                    return v1
                end

                return v1
            end,
        seedFromDecodedResponse = u35,
        getData = u22.getCachedItem,
        getInputData = function(a1, a2, a3)
            -- Line: 868
            -- upvalues: FFlagSduiFreshInputDataSignalOnRebuild (upval), u31 (val), Signals (upval)
            -- upvalues: resolveSduiCacheEntry (upval), u21 (ref)
            -- types: a1: string, a2: string?
            local v1
            local v2 = if not a2 then nil else if a2 == "" then nil else ("%*_%*"):format(a1, a2)

            if FFlagSduiFreshInputDataSignalOnRebuild and a3 then
                local v3 = v2 or a1
                v1 = u31[v3]

                if v1 == nil then
                    local v4, v5 = Signals.createSignal(0)
                    u31[v3] = {get = v4, set = v5}
                end

                v1.get(a3)
            end

            v1 = resolveSduiCacheEntry(u21, a1, v2)

            if v1 == nil then
                return nil
            end

            return v1.get(if a3 ~= nil then a3 else false)
        end,
        forEachInputData = if not FFlagSduiApiStoreUpdateInputData then
            nil
        else
            function(a1, a2) -- Line: 883; upvalues: u22 (ref), u21 (ref); types: a1: string, a2: function
                local v1, v2
                local v3 = u22.getCachedItem(a1).data(false)

                if v3 == nil then
                    return
                end

                local v4 = nil
                local v5 = nil

                for i in v3, v4, v5 do
                    v1 = u21[i]
                    v2 = if not v1 then nil else v1.get(false)

                    if v2 ~= nil and v6(i, v2) then
                        return
                    end
                end
            end,
        setInputDataField = if not FFlagSduiApiStoreUpdateInputData then
            nil
        else
            function(a1, a2, a3, a4)
                -- Line: 900
                -- upvalues: u22 (ref), u21 (ref)
                -- types: a1: string, a2: string, a3: string
                local v1 = u22.getCachedItem(a1).data(false)
                local v2 = u21[a2]

                if v1 ~= nil and v1[a2] ~= nil and v2 ~= nil then
                    local v3 = v2.get(false)
                    local v4 = if not v3 then nil else v3[a3]

                    if v4 ~= nil and a4 ~= nil then
                        local v5 = typeof(a4)

                        if v5 == typeof(v4) then
                            v5 = table.clone(v3)
                            v5[a3] = a4

                            v2.set(v5)

                            return true
                        end
                    end

                    return false
                end

                return false
            end,
        getRootConfig = function(a1, a2, a3)
            -- Line: 922
            -- upvalues: u22 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), resolveSduiCacheEntry (upval)
            -- types: a1: string, a3: string?
            local v1 = u22.getCachedItem(a1).data(a2)
            local v2 = if not FFlagSduiAlwaysCacheWithIdentifier then
                v1 and v1[a3 or a1]
            else
                resolveSduiCacheEntry(v1, a1, a3)

            if v2 then
                return v2.config
            end

            return nil
        end,
        getTitle = function(a1, a2, a3)
            -- Line: 938
            -- upvalues: u22 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), resolveSduiCacheEntry (upval)
            -- types: a1: string, a3: string?
            local v1 = u22.getCachedItem(a1).data(a2)
            local v2 = if not FFlagSduiAlwaysCacheWithIdentifier then
                v1 and v1[a3 or a1]
            else
                resolveSduiCacheEntry(v1, a1, a3)

            if v2 and v2.title ~= "" then
                return v2.title
            end

            return nil
        end,
        getDataUpdatedTimestamp = function(a1, a2, a3)
            -- Line: 950
            -- upvalues: u22 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), resolveSduiCacheEntry (upval)
            -- types: a1: string, a3: string?
            local v1 = u22.getCachedItem(a1).data(a2)
            local v2 = if not FFlagSduiAlwaysCacheWithIdentifier then
                v1 and v1[a3 or a1]
            else
                resolveSduiCacheEntry(v1, a1, a3)

            if v2 then
                return v2.dataUpdatedTimestamp
            end

            return nil
        end,
        getAccountGeneration = if not FFlagHomePageRefetchOnDataHydrationAccountReset then nil else u22.getAccountGeneration,
        getEntrySurfacing = function(a1, a2, a3)
            -- Line: 964
            -- upvalues: u22 (ref), FFlagSduiAlwaysCacheWithIdentifier (upval), resolveSduiCacheEntry (upval)
            -- types: a1: string, a2: string?
            local v1 = u22.getCachedItem(a1).data(a3)
            local v2 = if not FFlagSduiAlwaysCacheWithIdentifier then
                v1 and v1[a2 or a1]
            else
                resolveSduiCacheEntry(v1, a1, a2)

            if v2 then
                return v2.surfacing
            end

            return nil
        end,
        loadMoreFromApi = function(a1)
            -- Line: 976
            -- upvalues: u12 (ref), SduiLogger (upval), SduiErrors (upval), Promise (upval), u22 (ref)
            -- upvalues: FFlagSduiAlwaysCacheWithIdentifier (upval), resolveSduiCacheEntry (upval), Cryo (upval)
            -- upvalues: fetchIfNeeded (val)
            -- types: a1: table
            local v1
            local v2 = u12[a1.configKey]

            if not v2 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToPaginateRequest,
                    {message = ("No requestData for %*"):format(a1.configKey)},
                    "unknown"
                )
                return Promise.resolve()
            end

            local v3 = u22.getCachedItem(a1.configKey).data(false)

            if not FFlagSduiAlwaysCacheWithIdentifier then
                v1 = v3

                if v1 then
                    local identifier = a1.identifier or a1.configKey
                    v1 = v3[identifier]
                end
            else
                v1 = resolveSduiCacheEntry(v3, a1.configKey, a1.identifier)
            end

            if not v1 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToPaginateRequest,
                    {
                        message = ("No entry data for %*"):format(a1.configKey),
                        name = v2.surfaceKey,
                    },
                    v2.surfaceKey
                )
                return Promise.resolve()
            end

            local nextPageUrl = v1.nextPageUrl

            if nextPageUrl and nextPageUrl ~= "" then
                local v4 = {isPaginated = true, url = nextPageUrl, loadTimer = a1.loadTimer}

                if v2.postConfig and v1.nextPagePostBody then
                    v4.postConfig = Cryo.Dictionary.join(
                        v2.postConfig,
                        {body = v1.nextPagePostBody}
                    )
                end

                return fetchIfNeeded(Cryo.Dictionary.join(v2, v4), true)
            end

            return Promise.resolve()
        end,
        refreshFromApi = function(a1)
            -- Line: 1017
            -- upvalues: u12 (ref), SduiLogger (upval), SduiErrors (upval), Promise (upval), Cryo (upval)
            -- upvalues: FFlagSduiStreamingRefreshReplacesInputData (upval), fetchIfNeeded (val)
            -- types: a1: table
            local v1 = u12[a1.configKey]

            if not v1 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToFetchPage,
                    {message = ("No requestData for refresh: %*"):format(a1.configKey)},
                    "unknown"
                )
                return Promise.resolve()
            end

            if v1.refresh then
                return v1.refresh(a1.loadTimer)
            end

            local v2 = {
                url = (if not v1.buildRefreshUrl then nil else v1.buildRefreshUrl()) or v1.url,
                loadTimer = a1.loadTimer,
                isPaginated = Cryo.None,
            }

            if FFlagSduiStreamingRefreshReplacesInputData and not v1.enableInputDataMerge then
                v2.enableInputDataMerge = false
            end

            if v1.postConfig then
                local v3 = if not v1.buildRefreshPostBody then nil else v1.buildRefreshPostBody()

                if v3 then
                    v2.postConfig = Cryo.Dictionary.join(
                        v1.postConfig,
                        {body = v3}
                    )
                end
            end

            return fetchIfNeeded(Cryo.Dictionary.join(v1, v2), true)
        end,
    }
end