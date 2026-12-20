-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.handleSduiApiResponse
-- Decompile time: 42.57 ms

local mergeTables
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local Signals = require(Parent.Signals)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiUsageRecorder = SduiCoreSystem.SduiUsageRecorder
local recordTemplateUsage = SduiCoreSystem.recordTemplateUsage
local getSduiTemplateStore = require(SduiSharedUtilities.getSduiTemplateStore)
local SduiProtobufResponseHelpers = require(SduiSharedUtilities.SduiProtobufResponseHelpers)

require(SduiSharedUtilities.SduiLoadTimer)

local SduiRequestStatus = (require(SduiSharedUtilities.SduiIntegrationTypes)).SduiRequestStatus
local SduiInputDataMerge = require(SduiSharedUtilities.SduiInputDataMerge)
local processClientHints = require(SduiSharedUtilities.processClientHints)
local getSduiClientBindingBuilder = SduiCoreSystem.getSduiClientBindingBuilder
local createBuilderConfig = SduiCoreSystem.createBuilderConfig
local getSduiDataBinder = SduiCoreSystem.getSduiDataBinder
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier
local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagSduiStreamingRefreshReplacesInputData = require(Parent.SharedFlags).FFlagSduiStreamingRefreshReplacesInputData
local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint
local FFlagSduiFreshInputDataSignalOnRebuild = require(Parent.SharedFlags).FFlagSduiFreshInputDataSignalOnRebuild
local FFlagSduiSharedLocalizedLiterals = require(Parent.SharedFlags).FFlagSduiSharedLocalizedLiterals
local FFlagLuaAppSduiHomePageSupport = require(Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local Cryo = require(Parent.Cryo)

function mergeTables(a1, a2) -- Line: 52; upvalues: mergeTables (val); types: a1: table, a2: table
    local v1 = nil
    local v2 = nil
    local v3 = a1

    for i, j in a2, v1, v2 do
        if typeof(j) ~= "table" then
            v3[i] = j
        else
            if v3[i] == nil then
                v3[i] = {}
            end

            if not (#j > 0) then
                mergeTables(v3[i], j)
            else
                for k, n in j do
                    table.insert(v3[i], n)
                end
            end
        end
    end
end

local function getLocalizedLiteral(a1) -- Line: 76; upvalues: getSduiTemplateStore (val); types: a1: string
    return getSduiTemplateStore().getLocalizedLiterals()[a1]
end

return function(a1)
    -- Line: 92
    -- upvalues: FFlagSduiAllowNoConfigsBuilt (val), FFlagLuaAppEnableSduiHomePage (val)
    -- upvalues: FFlagSduiStreamingRefreshReplacesInputData (val), SduiRequestStatus (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), getSduiDataBinder (val), FFlagSduiErrorPaths (val), getSduiTemplateStore (val)
    -- upvalues: recordTemplateUsage (val), SduiUsageRecorder (val), SduiProtobufResponseHelpers (val)
    -- upvalues: FFlagSduiSharedLocalizedLiterals (val), addSduiErrorContextFields (val)
    -- upvalues: FFlagSduiPreloadImageClientHint (val), FFlagSduiAlwaysCacheWithIdentifier (val)
    -- upvalues: SduiInputDataMerge (val), FFlagSduiFreshInputDataSignalOnRebuild (val), Signals (val)
    -- upvalues: createBuilderConfig (val), getLocalizedLiteral (val), getSduiClientBindingBuilder (val)
    -- upvalues: FFlagLuaAppSduiHomePageSupport (val), Cryo (val), processClientHints (val)
    -- types: a1: table
    local componentInputData, enableStreamingMerge, err_5, identifier_2, success_5, v1, v2, v3, v4, v5, v6, v7, v8
    local response = a1.response
    local decodeResponse = a1.decodeResponse
    local parsePageEntriesFromResponse = a1.parsePageEntriesFromResponse
    local parseHydrationDataFromResponse = a1.parseHydrationDataFromResponse
    local parseTemplateEntriesFromResponse = a1.parseTemplateEntriesFromResponse
    local parseLocalizedLiteralsFromResponse = a1.parseLocalizedLiteralsFromResponse
    local getInputDataSignalsForRequest = a1.getInputDataSignalsForRequest
    local setInputDataSignalsForRequest = a1.setInputDataSignalsForRequest
    local loadTimer = a1.loadTimer
    local surfaceKey = a1.surfaceKey
    local configCacheKey = a1.configCacheKey

    if not configCacheKey then
        configCacheKey = a1.surfaceKey
    end

    local enableTemplateCache = a1.enableTemplateCache
    local paginateResponse = a1.paginateResponse
    local buildNextPageUrl = a1.buildNextPageUrl
    local buildNextPagePostBody = a1.buildNextPagePostBody
    local allowNoConfigsBuilt = if not FFlagSduiAllowNoConfigsBuilt then nil else a1.allowNoConfigsBuilt
    local mergeStrategy = a1.mergeStrategy
    local enableInputDataMerge = if FFlagLuaAppEnableSduiHomePage then
        a1.enableInputDataMerge
    else
        FFlagSduiStreamingRefreshReplacesInputData and a1.enableInputDataMerge

    assert(configCacheKey, "configCacheKey must exist")

    loadTimer.logNetRequestStats(
        response.stats or {}
    )

    loadTimer.logResponseDecodeBegin()

    local success, err = pcall(function() -- Line: 161; upvalues: decodeResponse (val), response (val)
        return (decodeResponse(response.responseBody))
    end)
    loadTimer.logResponseDecodeEnd()

    if not success then
        loadTimer.updateRequestStatus(SduiRequestStatus.FailedToLoad)

        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToDecodeResponse,
            {name = configCacheKey, message = err},
            surfaceKey
        )

        error("Failed to decode")
    end

    loadTimer.logResponseDataUpdateBegin()

    if parseHydrationDataFromResponse then
        local success_2, err_2 = pcall(function()
            -- Line: 185
            -- upvalues: parseHydrationDataFromResponse (val), err (val), getSduiDataBinder (upval)
            local v1 = parseHydrationDataFromResponse(err)

            if v1 ~= nil then
                getSduiDataBinder().updateDataStores(v1)
            end
        end)

        if not success_2 then
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.FailedToUpdateDataStores,
                {name = configCacheKey, message = err_2},
                surfaceKey
            )
        end
    end

    local u1393 = {}
    local u110 = nil

    if parseTemplateEntriesFromResponse then
        local success_3, err_3 = pcall(function()
            -- Line: 204
            -- upvalues: u1393 (ref), parseTemplateEntriesFromResponse (val), err (val), FFlagSduiErrorPaths (upval)
            -- upvalues: enableTemplateCache (val), u110 (ref), getSduiTemplateStore (upval), surfaceKey (val)
            -- upvalues: recordTemplateUsage (upval), SduiUsageRecorder (upval)
            local v1, v2, v3 = parseTemplateEntriesFromResponse(err, if not FFlagSduiErrorPaths then enableTemplateCache else true)
            u1393 = v2
            local v4 = v1
            local v5 = v3

            if FFlagSduiErrorPaths and not enableTemplateCache then
                u110 = v5
            end

            getSduiTemplateStore().addTemplates(v4)

            if enableTemplateCache then
                getSduiTemplateStore().recordSurfaceTemplates(surfaceKey, v5)
            end

            if v4 then
                for i, j in v4 do
                    pcall(recordTemplateUsage, surfaceKey, j)
                end

                SduiUsageRecorder.scheduleFlush()
            end
        end)

        if not success_3 then
            SduiLogger.reportError(
                SduiErrors.SduiErrorType.FailedToAddTemplates,
                {name = configCacheKey, message = err_3},
                surfaceKey
            )
        end
    end

    local function getTemplateIdForRCT(a1)
        -- Line: 244
        -- upvalues: enableTemplateCache (val), getSduiTemplateStore (upval), surfaceKey (val), u110 (ref)
        -- types: a1: string
        if enableTemplateCache then
            return getSduiTemplateStore().getCachedRobloxComponentToTemplateId(surfaceKey)[a1]
        end

        return u110 and u110[a1]
    end

    local function createErrorContextForRCT(a1, a2)
        -- Line: 251
        -- upvalues: surfaceKey (val), enableTemplateCache (val), getSduiTemplateStore (upval), u110 (ref)
        -- types: a1: string?
        local v1 = nil

        if a2 then
            v1 = if not a1 then surfaceKey else ("%*.%*"):format(surfaceKey, a1)
            local identifier = a2.identifier

            if identifier and identifier ~= "" then
                v1 = ("%*[%*]"):format(v1, identifier)
            end
        end

        return {
            fullName = v1,
            rctPath = a1,
            templateId = if not a1 then
                nil
            else
                if not enableTemplateCache then
                    u110 and u110[a1]
                else
                    getSduiTemplateStore().getCachedRobloxComponentToTemplateId(surfaceKey)[a1],
        }
    end

    loadTimer.logResponseDataUpdateEnd()
    loadTimer.logSduiTreeBuildBegin()

    local u1465 = if not parsePageEntriesFromResponse then {} else parsePageEntriesFromResponse(err)
    local u1485 = if not parseLocalizedLiteralsFromResponse then
        SduiProtobufResponseHelpers.parseLocalizedLiteralsFromResponse(err)
    else
        parseLocalizedLiteralsFromResponse(err)

    if FFlagSduiSharedLocalizedLiterals and u1485 then
        getSduiTemplateStore().addLocalizedLiterals(u1485)
    end

    local function resolveTemplateForRobloxComponent(a1, a2)
        -- Line: 302
        -- upvalues: u1393 (ref), getSduiTemplateStore (upval), surfaceKey (val), FFlagSduiErrorPaths (upval)
        -- upvalues: addSduiErrorContextFields (upval), createErrorContextForRCT (val), SduiLogger (upval)
        -- upvalues: SduiErrors (upval)
        -- types: a1: string
        local v1 = u1393[a1]

        if v1 == nil then
            v1 = getSduiTemplateStore().getTemplateForRobloxComponent(surfaceKey, a1)
        end

        if v1 == nil then
            local v2 = {
                name = a1,
                message = ("Backend omitted template for %* but it could not be resolved from the surface cache + template store"):format(a1),
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v2, (createErrorContextForRCT(a1, a2)))
            end

            SduiLogger.reportError(SduiErrors.SduiErrorType.MissingCachedTemplate, v2, surfaceKey)
        end

        return v1
    end

    local v9 = {}
    local v10 = nil
    local u1545 = if not FFlagSduiPreloadImageClientHint then nil else if paginateResponse then nil else {}
    local v11 = #u1465 > 1
    local v12 = nil
    local v13 = nil
    local v14 = a1

    for i, j in u1465, v12, v13 do
        local identifier = j.identifier
        v1 = if v11 then
            if not identifier then
                configCacheKey
            else
                if identifier == "" then configCacheKey else ("%*_%*"):format(configCacheKey, identifier)
        else
            if FFlagSduiAlwaysCacheWithIdentifier then
                if not identifier then
                    configCacheKey
                else
                    if identifier == "" then configCacheKey else ("%*_%*"):format(configCacheKey, identifier)
            else
                if not v14.cacheSingleEntryWithIdentifier then
                    configCacheKey
                else
                    if not identifier then
                        configCacheKey
                    else
                        if identifier == "" then
                            configCacheKey
                        else
                            ("%*_%*"):format(configCacheKey, identifier)
        componentInputData = j.componentInputData
        local u440 = getInputDataSignalsForRequest(v1)
        v2 = u440.get(false)
        enableStreamingMerge = v14.enableStreamingMerge

        if not paginateResponse then
            v3 = if FFlagLuaAppEnableSduiHomePage then
                enableInputDataMerge
            else
                if not FFlagSduiStreamingRefreshReplacesInputData then
                    enableStreamingMerge
                else
                    enableInputDataMerge

            if not v3 or not v2 then
                if FFlagSduiFreshInputDataSignalOnRebuild and setInputDataSignalsForRequest then
                    v3, v4 = Signals.createSignal(nil)
                    u440 = {get = v3, set = v4}
                end

                u440.set(componentInputData)
            elseif componentInputData then
                v3 = SduiInputDataMerge.merge(u440.get(false), componentInputData, mergeStrategy)
                u440.set(v3)
            end
        elseif not v2 then
            if FFlagSduiFreshInputDataSignalOnRebuild and setInputDataSignalsForRequest then
                v3, v4 = Signals.createSignal(nil)
                u440 = {get = v3, set = v4}
            end

            u440.set(componentInputData)
        elseif componentInputData then
            v3 = SduiInputDataMerge.merge(u440.get(false), componentInputData, mergeStrategy)
            u440.set(v3)
        end

        v4 = if paginateResponse then
            v2
        else
            (if FFlagLuaAppEnableSduiHomePage then
                enableInputDataMerge
            else
                if not FFlagSduiStreamingRefreshReplacesInputData then
                    enableStreamingMerge
                else
                    enableInputDataMerge)
                and v2

        if v4 then
            v4 = v9[v1] or {}
            v9[v1] = v4

            if not buildNextPageUrl then
                v9[v1].nextPageUrl = ""
            else
                v9[v1].nextPageUrl = buildNextPageUrl(err) or ""
            end

            if buildNextPagePostBody then
                v4 = buildNextPagePostBody(err)
                v5 = v9[v1]
                v5.nextPagePostBody = if not v4 then Cryo.None else v4
            end
        else
            local robloxComponentType = j.robloxComponentType

            if robloxComponentType then
                if not enableTemplateCache then
                    u594 = u1393[robloxComponentType]
                else
                    local u594 = resolveTemplateForRobloxComponent(robloxComponentType, if not FFlagSduiErrorPaths then nil else j)
                end

                if u594 then
                    success_5, err_5 = pcall(function()
                        -- Line: 429
                        -- upvalues: createBuilderConfig (upval), surfaceKey (val), configCacheKey (val)
                        -- upvalues: enableTemplateCache (val), resolveTemplateForRobloxComponent (val), u1393 (ref)
                        -- upvalues: FFlagSduiErrorPaths (upval), getTemplateIdForRCT (val)
                        -- upvalues: FFlagSduiSharedLocalizedLiterals (upval), u1485 (val), getLocalizedLiteral (upval)
                        -- upvalues: getSduiClientBindingBuilder (upval), u594 (val)
                        -- upvalues: FFlagLuaAppSduiHomePageSupport (upval), j (val), u440 (ref)
                        -- upvalues: robloxComponentType (val), identifier (val)
                        return (getSduiClientBindingBuilder().buildConfigForComponent(
                            u594,
                            if not FFlagLuaAppSduiHomePageSupport then u440.get else if not j.componentInputDataGetter then u440.get else j.componentInputDataGetter,
                            createBuilderConfig({
                                appPage = surfaceKey,
                                debugName = configCacheKey,
                                getTemplateForRobloxComponent = function(a1)
                                    -- Line: 433
                                    -- upvalues: enableTemplateCache (upval), resolveTemplateForRobloxComponent (upval)
                                    -- upvalues: u1393 (upval)
                                    if enableTemplateCache then
                                        return (resolveTemplateForRobloxComponent(a1))
                                    end

                                    return u1393[a1]
                                end,
                                getTemplateIdForRCT = if not FFlagSduiErrorPaths then nil else getTemplateIdForRCT,
                                localizedLiterals = if not FFlagSduiSharedLocalizedLiterals then u1485 else nil,
                                getLocalizedLiteral = if not FFlagSduiSharedLocalizedLiterals then nil else getLocalizedLiteral,
                                configKey = configCacheKey,
                            }),
                            nil,
                            nil,
                            nil,
                            nil,
                            if not FFlagSduiErrorPaths then nil else robloxComponentType,
                            if not FFlagSduiErrorPaths then nil else identifier
                        ))
                    end)

                    if not success_5 then
                        v7 = {name = robloxComponentType, message = ("%*"):format(err_5)}

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v7, (createErrorContextForRCT(robloxComponentType, j)))
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToBuildClientBindingConfig, v7, surfaceKey)
                    else
                        if FFlagSduiFreshInputDataSignalOnRebuild and setInputDataSignalsForRequest then
                            if v10 == nil then
                                v10 = {}
                            end

                            v10[v1] = u440
                        end

                        if v9[v1] then
                            v7 = {
                                name = robloxComponentType,
                                message = ("Existing config found for cacheKey %*. Need to specify identifer in page entry for multiple configs"):format(v1),
                            }

                            if FFlagSduiErrorPaths then
                                addSduiErrorContextFields(v7, err_5 and err_5.errorContext)
                            end

                            SduiLogger.reportError(SduiErrors.SduiErrorType.DuplicateOrMissingIdentifier, v7, surfaceKey)
                        end

                        v9[v1] = {
                            config = err_5,
                            dataUpdatedTimestamp = os.clock(),
                            identifier = identifier,
                            robloxComponentType = robloxComponentType,
                            category = j.category,
                            surfacing = j.surfacing,
                        }

                        if u1545 then
                            table.insert(u1545, err_5)
                        end
                    end

                    if j.title and v9[v1] then
                        v9[v1].title = j.title
                    end

                    v4 = v9[v1] or {}
                    v9[v1] = v4

                    if not buildNextPageUrl then
                        v9[v1].nextPageUrl = ""
                    else
                        v9[v1].nextPageUrl = buildNextPageUrl(err) or ""
                    end

                    if buildNextPagePostBody then
                        v4 = buildNextPagePostBody(err)
                        v5 = v9[v1]
                        v5.nextPagePostBody = if not v4 then Cryo.None else v4
                    end
                elseif not enableTemplateCache then
                    v6 = {
                        name = robloxComponentType,
                        message = ("Missing template for robloxComponentType %*"):format(robloxComponentType),
                    }

                    if FFlagSduiErrorPaths then
                        addSduiErrorContextFields(v6, (createErrorContextForRCT(robloxComponentType, j)))
                    end

                    SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToMapRobloxComponentToTemplate, v6, surfaceKey)
                end
            else
                v5 = {message = "Page entry missing robloxComponentType", name = configCacheKey}

                if FFlagSduiErrorPaths then
                    v6 = addSduiErrorContextFields
                    v8 = nil

                    if j then
                        v8 = surfaceKey
                        identifier_2 = j.identifier

                        if identifier_2 and identifier_2 ~= "" then
                            v8 = ("%*[%*]"):format(v8, identifier_2)
                        end
                    end

                    v6(
                        v5,
                        {fullName = v8}
                    )
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToAddTemplates, v5, surfaceKey)
            end
        end
    end

    if FFlagSduiFreshInputDataSignalOnRebuild and setInputDataSignalsForRequest and v10 then
        for k, n in v10 do
            setInputDataSignalsForRequest(configCacheKey, k, n)
        end
    end

    if not next(v9)
        and not paginateResponse
        and (if not FFlagSduiAllowNoConfigsBuilt then true else not allowNoConfigsBuilt) then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.NoComponentConfigsBuilt,
            {
                name = configCacheKey,
                message = ("No configs built when handling proto response for %*"):format(configCacheKey),
            },
            surfaceKey
        )
    end

    loadTimer.logSduiTreeBuildEnd()

    local function getTemplateForRobloxComponent(a1)
        -- Line: 552
        -- upvalues: enableTemplateCache (val), resolveTemplateForRobloxComponent (val), u1393 (ref)
        -- types: a1: string
        if enableTemplateCache then
            return (resolveTemplateForRobloxComponent(a1))
        end

        return u1393[a1]
    end

    local function getKnownTemplates()
        -- Line: 562
        -- upvalues: u1393 (ref), enableTemplateCache (val), getSduiTemplateStore (upval), surfaceKey (val)
        local v1 = {}
        local v2 = u1393

        for i, j in v2 do
            table.insert(v1, j)
        end

        if enableTemplateCache then
            local v3
            v2 = getSduiTemplateStore()

            for k, n in v2.getCachedRobloxComponentToTemplateId(surfaceKey) do
                v3 = v2.getTemplate(n)

                if v3 ~= nil then
                    table.insert(v1, v3)
                end
            end
        end

        return v1
    end

    loadTimer.logSduiClientHintsBegin()

    local success_4, err_4 = pcall(function()
        -- Line: 580
        -- upvalues: processClientHints (upval), u1465 (val), getTemplateForRobloxComponent (val)
        -- upvalues: getKnownTemplates (val), u1545 (val), configCacheKey (val), surfaceKey (val)
        local v1 = processClientHints
        local v2 = {
            pageEntries = u1465,
            getTemplateForRobloxComponent = getTemplateForRobloxComponent,
            getKnownTemplates = getKnownTemplates,
        }
        v2.builtConfigs = if not u1545 then nil else if not (#u1545 > 0) then nil else u1545
        v2.configKey = configCacheKey
        v2.surfaceKey = surfaceKey

        v1(v2)
    end)
    loadTimer.logSduiClientHintsEnd()

    if not success_4 then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToProcessClientHints,
            {name = configCacheKey, message = err_4},
            surfaceKey
        )
    end

    return v9, err
end