-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.ValidationManager
-- Decompile time: 56.39 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ValidationModuleLoader = require(Parent.validationSystem.ValidationModuleLoader)
local Constants = require(Parent.Constants)
local ValidationTestWrapper = require(Parent.validationSystem.ValidationTestWrapper)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local FetchContentIds = require(Parent.validationSystem.dataFetchModules.FetchContentIds)
local getUploadCategory = require(Parent.util.getUploadCategory)
local RecreateSceneFromEditables = require(Parent.util.RecreateSceneFromEditables)
local stripMeshFromGltf = require(Parent.util.stripMeshFromGltf)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local R15plusUtils = require(Parent.util.R15plusUtils)
local resetPhysicsData = require(Parent.util.resetPhysicsData)
local getFFlagDebugAllowHRDUploadOnBundleBackend = require(Parent.flags.getFFlagDebugAllowHRDUploadOnBundleBackend)
local getEngineFeatureEngineUGCValidateInstanceTreesEquivalent = require(Parent.flags.getEngineFeatureEngineUGCValidateInstanceTreesEquivalent)
local getFFlagUGCValidationAllowFullVaas = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local getFFlagUGCValidateAQSRequiresOnlySummary = require(Parent.flags.getFFlagUGCValidateAQSRequiresOnlySummary)
local getFFlagDebugUGCDisableAssetQualityChecks = require(Parent.flags.getFFlagDebugUGCDisableAssetQualityChecks)
local getEngineFeatureEngineDebugUGCValidationViaLocalRCC = require(Parent.flags.getEngineFeatureEngineDebugUGCValidationViaLocalRCC)
local getEngineFeatureEngineUGCValidateEmoteAnimationExport = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local RunService = game:GetService("RunService")
local AssetQualityService = game:GetService("AssetQualityService")

game:DefineFastInt("FullValidationTelemetryThrottleHundrethsPercent", 10000)

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local u115 = {
    eventName = "UgcFullValidationFinished",
    description = "Report result of ugc validation suite",
    links = "https://create.roblox.com/docs/art/validation-errors",
    backends = {"EventIngest"},
}
u115.throttlingPercentage = game:GetFastInt("FullValidationTelemetryThrottleHundrethsPercent")
u115.lastUpdated = {26, 9, 4}
local getFFlagDebugUGCValidationPrintNewStructureResults = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local getFIntUGCValidationFetchQualityMaxRetry = require(Parent.flags.getFIntUGCValidationFetchQualityMaxRetry)
local getEngineFeatureEngineAssetQualityV2SummaryFromUrl = require(Parent.flags.getEngineFeatureEngineAssetQualityV2SummaryFromUrl)
local getFIntUGCValidationFetchQualityRetryDelayMs = require(Parent.flags.getFIntUGCValidationFetchQualityRetryDelayMs)
local v1 = {}
local u144 = {Publish = true, Backend = true, Internal = true}
local u145 = {InExpServer = true, InExpClient = true}
local u146 = {
    Toolbox = ValidationEnums.ConsumerEnv.Studio,
    AutoSetup = ValidationEnums.ConsumerEnv.Studio,
    Publish = ValidationEnums.ConsumerEnv.Backend,
    Backend = ValidationEnums.ConsumerEnv.Backend,
    Internal = ValidationEnums.ConsumerEnv.Backend,
    InExpServer = ValidationEnums.ConsumerEnv.IEC,
    InExpClient = ValidationEnums.ConsumerEnv.IEC,
}
local AssetQualityFetchStatus = ValidationEnums.AssetQualityFetchStatus
local u171 = if not getEngineFeatureEngineDebugUGCValidationViaLocalRCC() then
    nil
else
    {
        [ValidationEnums.ValidationModule.DescendantIdsAllowed] = true,
        [ValidationEnums.ValidationModule.DescendantIdsPublished] = true,
    }

local function initRunVariables(a1, a2)
    -- Line: 96
    -- upvalues: ValidationModuleLoader (val), getFFlagDebugUGCDisableAssetQualityChecks (val)
    -- upvalues: getFFlagUGCValidateAQSRequiresOnlySummary (val), RecreateSceneFromEditables (val)
    -- types: a1: string
    local isAssetQualityModule, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local skipModules = a2.skipModules
    local allModules = ValidationModuleLoader.allModules
    local v7 = nil
    local v8 = nil
    local v9, v10 = a2, a1

    for i, j in allModules, v7, v8 do
        if not skipModules[i] then
            if not getFFlagDebugUGCDisableAssetQualityChecks() then
                if table.find(j.categories, v10) then
                    if j.fflag() then
                        v1 = j.shadowFlag() and not j.fflag()

                        for k, n in j.requiredData do
                            v6[n] = true
                        end

                        for m, i5 in j.conditionalData do
                            v6[i5] = true
                        end

                        isAssetQualityModule = j.isAssetQualityModule

                        if isAssetQualityModule then
                            table.insert(v4, i)
                        end

                        v3 = {}

                        for i6, i7 in j.prereqTests do
                            v3[i7] = true
                        end

                        v5[i] = {
                            name = i,
                            prereqs = v3,
                            postreqs = {},
                            isQuality = isAssetQualityModule,
                            isShadow = v1,
                        }
                    elseif j.shadowFlag() then
                        v1 = j.shadowFlag() and not j.fflag()

                        for i8, i9 in j.requiredData do
                            v6[i9] = true
                        end

                        for i10, i11 in j.conditionalData do
                            v6[i11] = true
                        end

                        isAssetQualityModule = j.isAssetQualityModule

                        if isAssetQualityModule then
                            table.insert(v4, i)
                        end

                        v3 = {}

                        for i12, i13 in j.prereqTests do
                            v3[i13] = true
                        end

                        v5[i] = {
                            name = i,
                            prereqs = v3,
                            postreqs = {},
                            isQuality = isAssetQualityModule,
                            isShadow = v1,
                        }
                    end
                end
            elseif not v9.skipAssetQualityChecks then
                if table.find(j.categories, v10) then
                    if j.fflag() then
                        v1 = j.shadowFlag() and not j.fflag()

                        for i14, i15 in j.requiredData do
                            v6[i15] = true
                        end

                        for i16, i17 in j.conditionalData do
                            v6[i17] = true
                        end

                        isAssetQualityModule = j.isAssetQualityModule

                        if isAssetQualityModule then
                            table.insert(v4, i)
                        end

                        v3 = {}

                        for i18, i19 in j.prereqTests do
                            v3[i19] = true
                        end

                        v5[i] = {
                            name = i,
                            prereqs = v3,
                            postreqs = {},
                            isQuality = isAssetQualityModule,
                            isShadow = v1,
                        }
                    elseif j.shadowFlag() then
                        v1 = j.shadowFlag() and not j.fflag()

                        for i20, i21 in j.requiredData do
                            v6[i21] = true
                        end

                        for i22, i23 in j.conditionalData do
                            v6[i23] = true
                        end

                        isAssetQualityModule = j.isAssetQualityModule

                        if isAssetQualityModule then
                            table.insert(v4, i)
                        end

                        v3 = {}

                        for i24, i25 in j.prereqTests do
                            v3[i25] = true
                        end

                        v5[i] = {
                            name = i,
                            prereqs = v3,
                            postreqs = {},
                            isQuality = isAssetQualityModule,
                            isShadow = v1,
                        }
                    end
                end
            elseif not j.isAssetQualityModule and table.find(j.categories, v10) then
                if j.fflag() then
                    v1 = j.shadowFlag() and not j.fflag()

                    for i26, i27 in j.requiredData do
                        v6[i27] = true
                    end

                    for i28, i29 in j.conditionalData do
                        v6[i29] = true
                    end

                    isAssetQualityModule = j.isAssetQualityModule

                    if isAssetQualityModule then
                        table.insert(v4, i)
                    end

                    v3 = {}

                    for i30, i31 in j.prereqTests do
                        v3[i31] = true
                    end

                    v5[i] = {
                        name = i,
                        prereqs = v3,
                        postreqs = {},
                        isQuality = isAssetQualityModule,
                        isShadow = v1,
                    }
                elseif j.shadowFlag() then
                    v1 = j.shadowFlag() and not j.fflag()

                    for i32, i33 in j.requiredData do
                        v6[i33] = true
                    end

                    for i34, i35 in j.conditionalData do
                        v6[i35] = true
                    end

                    isAssetQualityModule = j.isAssetQualityModule

                    if isAssetQualityModule then
                        table.insert(v4, i)
                    end

                    v3 = {}

                    for i36, i37 in j.prereqTests do
                        v3[i37] = true
                    end

                    v5[i] = {
                        name = i,
                        prereqs = v3,
                        postreqs = {},
                        isQuality = isAssetQualityModule,
                        isShadow = v1,
                    }
                end
            end
        end
    end

    if getFFlagUGCValidateAQSRequiresOnlySummary() and #v4 > 0 and v9.aqFetchStage == "scene" then
        for i38, i39 in RecreateSceneFromEditables.requiredData do
            v6[i39] = true
        end
    end

    v7 = nil
    v8 = nil

    for i40, i41 in v5, v7, v8 do
        v1 = nil
        v2 = nil

        for i42, i43 in i41.prereqs, v1, v2 do
            if v5[i42] == nil then
                error(string.format("%s is needed for %s to run, but is not an included test", i42, i40))
            end

            table.insert(v5[i42].postreqs, i40)
        end
    end

    return v4, v5, v6
end

local function fetchQualityResults(a1, a2)
    -- Line: 175
    -- upvalues: AssetQualityService (val), AssetQualityFetchStatus (val)
    -- upvalues: getFFlagUGCValidateAQSRequiresOnlySummary (val), RecreateSceneFromEditables (val)
    -- upvalues: FetchAllDesiredData (val), getEngineFeatureEngineUGCValidateEmoteAnimationExport (val)
    -- upvalues: ValidationEnums (val), stripMeshFromGltf (val), getFIntUGCValidationFetchQualityRetryDelayMs (val)
    -- upvalues: getFIntUGCValidationFetchQualityMaxRetry (val)
    -- upvalues: getEngineFeatureEngineAssetQualityV2SummaryFromUrl (val), getFFlagUGCValidationAllowFullVaas (val)
    -- upvalues: HttpService (val), getFFlagDebugUGCValidationPrintNewStructureResults (val)
    -- types: a2: table
    local v1

    if not AssetQualityService then
        a1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchFailure
        a1.aqsFetchMetrics.fetchFailureReason = "Not enabled"

        return
    end

    local v2 = nil
    local aqFetchData = nil
    local u125 = nil

    if a1.consumerConfig.aqFetchStage == "scene" then
        local success, err = pcall(function()
            -- Line: 189
            -- upvalues: getFFlagUGCValidateAQSRequiresOnlySummary (upval), RecreateSceneFromEditables (upval), a1 (val)
            -- upvalues: FetchAllDesiredData (upval), u125 (ref), aqFetchData (ref), AssetQualityService (upval)
            if getFFlagUGCValidateAQSRequiresOnlySummary() then
                for i, j in RecreateSceneFromEditables.requiredData do
                    if a1[j] == FetchAllDesiredData.DATA_FETCH_FAILURE then
                        error((("Missing scene data: %*"):format(j)))
                    end
                end
            end

            u125 = RecreateSceneFromEditables.createModelForGltfExport(a1)
            aqFetchData = AssetQualityService:GenerateAssetQualityGltfFromInstanceAsync(u125)
        end)
        v2 = err

        if getEngineFeatureEngineUGCValidateEmoteAnimationExport()
            and success
            and aqFetchData
            and a1.uploadCategory == ValidationEnums.UploadCategory.EMOTE_ANIMATION then
            local success_2, err_2 = pcall(stripMeshFromGltf, aqFetchData)

            if success_2 then
                aqFetchData = err_2
            end
        end
    else
        if a1.consumerConfig.aqFetchStage == "gltf" then
            aqFetchData = a1.consumerConfig.aqFetchData
        end

        v1 = true
    end

    if v1 then
        local err_3, success_3
        local v3 = getFIntUGCValidationFetchQualityRetryDelayMs()
        local v4 = 1 + getFIntUGCValidationFetchQualityMaxRetry()

        for i = 1, v4 do
            if i > 1 and v3 > 0 then
                task.wait(v3 / 1000)
            end

            success_3, err_3 = pcall(function()
                -- Line: 223
                -- upvalues: a1 (val), i (val), getEngineFeatureEngineAssetQualityV2SummaryFromUrl (upval)
                -- upvalues: getFFlagUGCValidationAllowFullVaas (upval), AssetQualityService (upval), a2 (val)
                -- upvalues: aqFetchData (ref), HttpService (upval)
                local v1
                a1.aqsFetchMetrics.fetchAttemptCount = i
                local v2 = os.clock()

                if a1.consumerConfig.aqFetchStage == "jobId" then
                    local aqJobId = if not getEngineFeatureEngineAssetQualityV2SummaryFromUrl() then
                        a1.consumerConfig.aqFetchData
                    else
                        a1.consumerConfig.aqJobId
                    v1 = if not getFFlagUGCValidationAllowFullVaas() then
                        AssetQualityService:FetchAssetQualitySummaryFromJobIdAsync(aqJobId, a2)
                    else
                        if aqJobId == nil then
                            AssetQualityService:FetchAssetQualitySummaryFromJobIdAsync(aqJobId, a2)
                        else
                            if aqJobId == "" then
                                AssetQualityService:FetchAssetQualitySummaryFromJobIdAsync(aqJobId, a2)
                            else
                                AssetQualityService:FetchAssetQualitySummaryFromJobIdV2Async(aqJobId, a2)
                else
                    v1 = if a1.consumerConfig.aqFetchStage ~= "summaryUrl" then
                        AssetQualityService:FetchAssetQualitySummaryFromGltfAsync(aqFetchData, a2)
                    else
                        AssetQualityService:FetchAssetQualitySummaryFromUrlAsync(a1.consumerConfig.aqSummaryUrl, a1.consumerConfig.aqJobId, a2)
                end

                local v3 = 1000 * (os.clock() - v2)
                a1.aqsFetchMetrics.visualizationUrl = v1.visualizationUrl
                a1.aqsFetchMetrics.fetchTimeMs = v3
                a1.aqsFetchMetrics.aqJobId = v1.aqJobId
                a1.aqsSummaryData = HttpService:JSONDecode(v1.rawJson)
            end)
            v2 = err_3

            if success_3 then
                break
            end
        end
    end

    if not v1 then
        a1.aqsFetchMetrics.fetchFailureReason = v2
        a1.aqsSummaryData = FetchAllDesiredData.DATA_FETCH_FAILURE
        a1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchFailure

        if getFFlagDebugUGCValidationPrintNewStructureResults() then
            print("AQS fetch failure:", v2)
        end
    else
        a1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchSuccess

        if getFFlagDebugUGCValidationPrintNewStructureResults() then
            print(string.format("AQS fetch success: aqJobId=%s attempts=%d fetchTimeMs=%d", a1.aqsFetchMetrics.aqJobId or "", a1.aqsFetchMetrics.fetchAttemptCount or 0, a1.aqsFetchMetrics.fetchTimeMs or 0))
            print(a1.aqsSummaryData)
        end
    end

    if u125 then
        u125:Destroy()
    end
end

local function getNextLayer(a1, a2) -- Line: 292; types: a1: table, a2: boolean
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if next(j.prereqs) == nil then
            if a2 or not j.isQuality then
                table.insert(v1, i)
            end
        end
    end

    return v1
end

local function populateRelevantSourceStrings(a1) -- Line: 307; upvalues: ErrorSourceStrings (val)
    local failureStringKey, failureStringKey_2, v1, v2, v3

    local function capture(a1_2) -- Line: 308; upvalues: ErrorSourceStrings (upval), a1 (val); types: a1_2: string
        local v1 = a1_2:split(".")
        local v2 = v1[#v1]
        local v3 = ErrorSourceStrings.Values[v2]

        if v3 then
            a1.relevantSourceStrings[a1_2] = v3
        end
    end

    local v4 = nil
    local v5 = nil

    for i, j in a1.failureMap, v4, v5 do
        for k, n in j do
            failureStringKey_2 = n.failureStringKey
            v1 = failureStringKey_2:split(".")
            v2 = v1[#v1]
            v3 = ErrorSourceStrings.Values[v2]

            if v3 then
                a1.relevantSourceStrings[failureStringKey_2] = v3
            end
        end
    end

    v4 = nil
    v5 = nil

    for m, i5 in a1.warningMap, v4, v5 do
        for i6, i7 in i5 do
            failureStringKey = i7.failureStringKey
            v1 = failureStringKey:split(".")
            v2 = v1[#v1]
            v3 = ErrorSourceStrings.Values[v2]

            if v3 then
                a1.relevantSourceStrings[failureStringKey] = v3
            end
        end
    end
end

local function getDebugLabel(a1) -- Line: 329
    local uploadEnum = a1.uploadEnum

    if uploadEnum.assetType then
        return uploadEnum.assetType.Name
    end

    if uploadEnum.bundleType then
        return uploadEnum.bundleType.Name
    end

    return "?"
end

local function reportFullResult(a1, a2, a3)
    -- Line: 339
    -- upvalues: AssetQualityFetchStatus (val), RbxAnalyticsService (val), getFFlagUGCValidationAllowFullVaas (val)
    -- upvalues: TelemetryService (val), u115 (val), getFFlagDebugUGCValidationPrintNewStructureResults (val)
    -- types: a3: number
    local v1 = a2.aqsFetchMetrics.fetchStatus ~= AssetQualityFetchStatus.assetQualityFetchNA
    local v2 = {
        validationJobId = a2.jobId,
        bundleJobId = a2.consumerConfig.telemetryBundleId,
        rootInstanceId = a2.consumerConfig.telemetryRootId,
        studioSid = RbxAnalyticsService:GetSessionId(),
        clientId = RbxAnalyticsService:GetClientId(),
        placeId = game.PlaceId,
        validationSource = a2.consumerConfig.source,
    }
    v2.assetType = a2.uploadEnum.assetType and a2.uploadEnum.assetType.Value or 0
    v2.bundleType = a2.uploadEnum.bundleType and a2.uploadEnum.bundleType.Value or 0
    v2.numFailures = a1.numFailures
    v2.passed = a1.pass
    v2.durationMs = a3
    v2.uploadCategory = a2.uploadCategory
    v2.aqFetchStatus = a2.aqsFetchMetrics.fetchStatus
    v2.aqFetchAttemptCount = v1 and a2.aqsFetchMetrics.fetchAttemptCount or 0
    v2.aqFetchTimeMs = v1 and a2.aqsFetchMetrics.fetchTimeMs or 0
    v2.aqFetchFailureReason = v1 and a2.aqsFetchMetrics.fetchFailureReason or ""
    v2.aqJobId = a2.aqsFetchMetrics.aqJobId or ""

    if getFFlagUGCValidationAllowFullVaas() then
        v2.isVaas = a2.consumerConfig.isVaaS or false
        v2.aqFetchStage = a2.consumerConfig.aqFetchStage
    end

    TelemetryService:LogEvent(
        u115,
        {customFields = v2}
    )

    if getFFlagDebugUGCValidationPrintNewStructureResults() then
        local _print_2, failureStringKey, format_2, instancePath, v3, v4
        local _print = print
        local format = string.format
        local uploadEnum = a2.uploadEnum

        _print(format("==== %s Validation end ==== pass=%s numFailures=%d numWarnings=%d durationMs=%d", if not uploadEnum.assetType then if not uploadEnum.bundleType then "?" else uploadEnum.bundleType.Name else uploadEnum.assetType.Name, tostring(a1.pass), a1.numFailures, a1.numWarnings, a3))

        local v5 = nil
        local v6 = nil

        for i, j in a1.failureMap, v5, v6 do
            v3 = nil
            v4 = nil

            for k, n in j, v3, v4 do
                _print_2 = print
                format_2 = string.format
                failureStringKey = n.failureStringKey
                instancePath = if n.instancePath == "" then "<root>" else n.instancePath

                _print_2(format_2("  FAIL %s: %s @ %s", i, failureStringKey, instancePath))
            end
        end

        print(a1)
    end
end

local function updateResultData(a1, a2, a3, a4, a5)
    -- Line: 396
    -- upvalues: ValidationEnums (val)
    -- types: a2: table, a4: string, a5: boolean
    local validationEnum = a3.validationEnum

    if a5 or not a2[validationEnum].isShadow then
        a1.states[validationEnum] = a3.status

        if a3.status ~= ValidationEnums.Status.PASS then
            a1.pass = false
            a1.numFailures = a1.numFailures + math.max(1, #a3.failures)
        end

        if #a3.failures > 0 then
            a1.failureMap[validationEnum] = a3.failures
        end

        if #a3.warnings > 0 then
            a1.warningMap[validationEnum] = a3.warnings
            a1.numWarnings = a1.numWarnings + #a3.warnings
        end

        if a3.status == ValidationEnums.Status.ERROR then
            a1.ranIntoInternalError = true
        end
    end

    for i, j in a2[validationEnum].postreqs do
        a2[j].prereqs[validationEnum] = nil
    end

    a2[validationEnum] = nil
end

local function createConsumerConfigWithDefaults(a1)
    -- Line: 434
    -- upvalues: u171 (val), u146 (val), getFFlagUGCValidationAllowFullVaas (val), ValidationEnums (val)
    -- upvalues: getEngineFeatureEngineAssetQualityV2SummaryFromUrl (val)
    local v1 = table.clone(a1)

    if v1.enforceR15FolderStructure == nil then
        v1.enforceR15FolderStructure = true
    end

    if v1.enforceShadowValidations == nil then
        v1.enforceShadowValidations = false
    end

    v1.telemetryBundleId = v1.telemetryBundleId or ""
    v1.telemetryRootId = v1.telemetryRootId or ""
    local preloadedEditableMeshes = v1.preloadedEditableMeshes or {}
    v1.preloadedEditableMeshes = preloadedEditableMeshes
    local preloadedEditableImages = v1.preloadedEditableImages or {}
    v1.preloadedEditableImages = preloadedEditableImages
    local preloadedHsrAssets = v1.preloadedHsrAssets or {}
    v1.preloadedHsrAssets = preloadedHsrAssets
    local preloadedCurveAnimations = v1.preloadedCurveAnimations or {}
    v1.preloadedCurveAnimations = preloadedCurveAnimations
    local skipModules = v1.skipModules or {}
    v1.skipModules = skipModules

    if u171 then
        v1.skipModules = table.clone(v1.skipModules)

        for i in u171 do
            v1.skipModules[i] = true
        end
    end

    v1.skipAssetQualityChecks = v1.skipAssetQualityChecks or false
    v1.skipPhysicsDataReset = v1.skipPhysicsDataReset or false
    v1.isVaaS = v1.isVaaS or false
    v1.consumerEnv = u146[v1.source]

    assert(v1.consumerEnv ~= nil, (("unknown consumer source: %*"):format((tostring(v1.source)))))

    if not getFFlagUGCValidationAllowFullVaas() or not v1.isVaaS then
        v1.validationEnv = v1.consumerEnv
    else
        v1.validationEnv = ValidationEnums.ValidationEnv.Backend
    end

    local backendConfigs = v1.backendConfigs or {}
    v1.backendConfigs = backendConfigs
    local iecConfigs = v1.iecConfigs or {}
    v1.iecConfigs = iecConfigs
    v1.aqFetchStage = v1.aqFetchStage or "scene"
    v1.aqFetchData = v1.aqFetchData or ""
    local aqFetchData = v1.aqFetchData

    if not getEngineFeatureEngineAssetQualityV2SummaryFromUrl() then
        assert(v1.aqFetchStage ~= "summaryUrl", "aqFetchStage \"summaryUrl\" requires EngineAssetQualityV2SummaryFromUrl")
    else
        v1.aqJobId = v1.aqJobId or ""
        v1.aqSummaryUrl = v1.aqSummaryUrl or ""

        if v1.aqFetchStage == "jobId" then
            aqFetchData = v1.aqJobId
        elseif v1.aqFetchStage == "summaryUrl" then
            aqFetchData = v1.aqSummaryUrl
        end
    end

    assert(v1.aqFetchStage == "scene" == (aqFetchData == ""), (("aqFetchData/aqJobId/aqSummaryUrl (per stage) must be non-empty iff aqFetchStage is not \"scene\" (got stage=\"%*\")"):format(v1.aqFetchStage)))

    return v1
end

local function runValidationOnRootInstance(a1)
    -- Line: 502
    -- upvalues: getFFlagDebugUGCValidationPrintNewStructureResults (val), getFFlagUGCValidationAllowFullVaas (val)
    -- upvalues: getUploadCategory (val), initRunVariables (val), AssetQualityFetchStatus (val)
    -- upvalues: getEngineFeatureEngineAssetQualityV2SummaryFromUrl (val), ValidationTestWrapper (val)
    -- upvalues: ValidationEnums (val), updateResultData (val), populateRelevantSourceStrings (val)
    -- upvalues: reportFullResult (val), FetchContentIds (val), resetPhysicsData (val), u144 (val)
    -- upvalues: FetchAllDesiredData (val), RunService (val), fetchQualityResults (val), getNextLayer (val), u145 (val)
    local v1, v2, v3
    local v4 = os.clock()
    local rootInstance = a1.rootInstance
    local assetType = a1.uploadEnum.assetType
    local bundleType = a1.uploadEnum.bundleType
    local consumerConfig = a1.consumerConfig

    if getFFlagDebugUGCValidationPrintNewStructureResults() then
        local _print = print
        local format = string.format
        local uploadEnum = a1.uploadEnum

        _print(format("==== %s Validation begin ==== jobId=%s source=%s", if not uploadEnum.assetType then if not uploadEnum.bundleType then "?" else uploadEnum.bundleType.Name else uploadEnum.assetType.Name, a1.jobId, a1.consumerConfig.source))
    end

    local v5 = {
        pass = true,
        numFailures = 0,
        numWarnings = 0,
        ranIntoInternalError = false,
        aqJobId = "",
        validationJobId = a1.jobId,
    }
    v5.telemetryBundleId = if not getFFlagUGCValidationAllowFullVaas() then
        nil
    else
        consumerConfig.telemetryBundleId
    v5.states = {}
    v5.failureMap = {}
    v5.warningMap = {}
    v5.relevantSourceStrings = {}
    local v6 = getUploadCategory(rootInstance, assetType, bundleType)
    local v7, v8, v9 = initRunVariables(v6, consumerConfig)
    a1.uploadCategory = v6
    a1.aqsFetchMetrics = {
        fetchStatus = AssetQualityFetchStatus.assetQualityFetchNA,
        aqJobId = if not getEngineFeatureEngineAssetQualityV2SummaryFromUrl() then
            if consumerConfig.aqFetchStage ~= "jobId" then nil else consumerConfig.aqFetchData
        else
            consumerConfig.aqJobId,
    }

    updateResultData(v5, v8, ValidationTestWrapper(ValidationEnums.ValidationModule.ExpectedRootSchema, a1, v5.states), a1.jobId, consumerConfig.enforceShadowValidations)

    if v5.states[ValidationEnums.ValidationModule.ExpectedRootSchema]
        ~= ValidationEnums.Status.PASS then
        populateRelevantSourceStrings(v5)

        v5.aqJobId = a1.aqsFetchMetrics.aqJobId or ""
        reportFullResult(v5, a1, -1)

        return v5
    end

    local DescendantIdsPublished = ValidationEnums.ValidationModule.DescendantIdsPublished

    if v8[DescendantIdsPublished] then
        a1.contentIds = FetchContentIds.getData(a1)
        updateResultData(v5, v8, ValidationTestWrapper(DescendantIdsPublished, a1, v5.states), a1.jobId, consumerConfig.enforceShadowValidations)

        v2 = v5.states[DescendantIdsPublished]

        if v2 ~= nil and v2 ~= ValidationEnums.Status.PASS then
            populateRelevantSourceStrings(v5)

            v5.aqJobId = a1.aqsFetchMetrics.aqJobId or ""
            reportFullResult(v5, a1, 1000 * (os.clock() - v4))

            return v5
        end
    end

    if getFFlagUGCValidationAllowFullVaas()
        and a1.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend then
        v1 = {skipPhysicsDataReset = a1.consumerConfig.skipPhysicsDataReset}
        resetPhysicsData(
            {a1.rootInstance},
            {isServer = true, bypassFlags = v1}
        )
    end

    v1 = u144[consumerConfig.source]
        or consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend
    FetchAllDesiredData.storeDesiredData(a1, v9)

    if #v7 > 0 then
        a1.aqsFetchMetrics.fetchStatus = AssetQualityFetchStatus.assetQualityFetchInProgress

        if not v1 then
            task.spawn(fetchQualityResults, a1, v7)
        else
            RunService:Run()
            fetchQualityResults(a1, v7)
            RunService:Pause()
        end
    end

    while next(v8) ~= nil do
        v3 = getNextLayer(v8, not (a1.aqsFetchMetrics.fetchStatus == AssetQualityFetchStatus.assetQualityFetchInProgress))

        if #v3 == 0 and not v2 then
            error("Impossible to complete all layers")
        end

        for i, j in v3 do
            updateResultData(v5, v8, ValidationTestWrapper(j, a1, v5.states), a1.jobId, consumerConfig.enforceShadowValidations)

            if u145[consumerConfig.source] and not v1 then
                task.wait()
            end
        end

        if v2 and not v1 then
            task.wait()
        end
    end

    populateRelevantSourceStrings(v5)

    v5.aqJobId = a1.aqsFetchMetrics.aqJobId or ""
    reportFullResult(v5, a1, 1000 * (os.clock() - v4))

    return v5
end

local function getRootInstance(a1) -- Line: 641; upvalues: Constants (val); types: a1: table
    if #a1 == 0 then
        return nil
    end

    for i, j in a1 do
        if j.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
            return j
        end
    end

    return a1[1]
end

local function findFolderByName(a1, a2, a3) -- Line: 656; types: a1: table, a2: string, a3: boolean
    for i, j in a1 do
        if j.Name == a2 then
            return j
        end
    end

    if a3 then
        return a1[1]
    end

    return nil
end

local function synthesizeRootFromFolders(a1, a2, a3) -- Line: 671; types: a2: string, a3: boolean
    local allSelectedInstances, v1
    local Folder = Instance.new("Folder")
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        allSelectedInstances = j.allSelectedInstances

        for k, n in allSelectedInstances do
            if n.Name == v4 then
                v1 = n

                if v1 ~= nil then
                    if v1:IsA("Folder") then
                        for m, i5 in v1:GetChildren() do
                            i5:Clone().Parent = Folder
                        end
                    elseif not v1:IsA("Model") then
                        v1:Clone().Parent = Folder
                    else
                        for i6, i7 in v1:GetChildren() do
                            i7:Clone().Parent = Folder
                        end
                    end
                end

                break
            end
        end

        v1 = if not v5 then nil else allSelectedInstances[1]

        if v1 ~= nil then
            if v1:IsA("Folder") then
                for i8, i9 in v1:GetChildren() do
                    i9:Clone().Parent = Folder
                end
            elseif not v1:IsA("Model") then
                v1:Clone().Parent = Folder
            else
                for i10, i11 in v1:GetChildren() do
                    i11:Clone().Parent = Folder
                end
            end
        end
    end

    return Folder
end

function v1.ValidateAsset(a1, a2, a3)
    -- Line: 698
    -- upvalues: HttpService (val), Constants (val), getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val)
    -- upvalues: createConsumerConfigWithDefaults (val), runValidationOnRootInstance (val)
    -- types: a1: table
    local v1
    local v2 = {jobId = HttpService:GenerateGUID(), entrypointInput = a1}

    if #a1 ~= 0 then
        for i, j in a1 do
            if j.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
                v2.rootInstance = j

                if getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() then
                    for k, n in a1 do
                        if n.Name == Constants.FOLDER_NAMES.R15Fixed then
                            v2.r15LegacyDuplicateRoot = n
                            v2.uploadEnum = {assetType = a2}
                            v2.consumerConfig = createConsumerConfigWithDefaults(a3)
                            v2.hsrAssets = {}

                            return (runValidationOnRootInstance(v2))
                        end
                    end
                end

                v2.r15LegacyDuplicateRoot = nil
                v2.uploadEnum = {assetType = a2}
                v2.consumerConfig = createConsumerConfigWithDefaults(a3)
                v2.hsrAssets = {}

                return (runValidationOnRootInstance(v2))
            end
        end

        v1 = a1[1]
    else
        v1 = nil
    end

    v2.rootInstance = v1

    if getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() then
        for m, i5 in a1 do
            if i5.Name == Constants.FOLDER_NAMES.R15Fixed then
                v2.r15LegacyDuplicateRoot = i5
                v2.uploadEnum = {assetType = a2}
                v2.consumerConfig = createConsumerConfigWithDefaults(a3)
                v2.hsrAssets = {}

                return (runValidationOnRootInstance(v2))
            end
        end
    end

    v2.r15LegacyDuplicateRoot = nil
    v2.uploadEnum = {assetType = a2}
    v2.consumerConfig = createConsumerConfigWithDefaults(a3)
    v2.hsrAssets = {}

    return (runValidationOnRootInstance(v2))
end

function v1.ValidateFinalizedBundle(a1, a2, a3)
    -- Line: 720
    -- upvalues: getFFlagDebugAllowHRDUploadOnBundleBackend (val), R15plusUtils (val), Constants (val)
    -- upvalues: getEngineFeatureEngineUGCValidateInstanceTreesEquivalent (val), synthesizeRootFromFolders (val)
    -- upvalues: HttpService (val), createConsumerConfigWithDefaults (val), runValidationOnRootInstance (val)
    local v1, v2, v3, v4, v5

    if getFFlagDebugAllowHRDUploadOnBundleBackend() then
        local setIsBackendBundleUpload = R15plusUtils.setIsBackendBundleUpload
        v3 = true

        if a3.source ~= "Publish" then
            v3 = a3.source == "Backend"
        end

        setIsBackendBundleUpload(v3)
    end

    v3 = nil

    if a2 == Enum.BundleType.Animations then
        local allSelectedInstances
        local Model = Instance.new("Model")
        v4 = nil
        v5 = nil

        for i12, i13 in a1, v4, v5 do
            allSelectedInstances = i13.allSelectedInstances

            if #allSelectedInstances ~= 0 then
                for i14, i15 in allSelectedInstances do
                    if i15.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
                        v1 = i15

                        if v1 ~= nil then
                            v1:Clone().Parent = Model
                        end

                        break
                    end
                end

                v1 = allSelectedInstances[1]
            else
                v1 = nil
            end

            if v1 ~= nil then
                v1:Clone().Parent = Model
            end
        end

        v2 = Model
    elseif not getEngineFeatureEngineUGCValidateInstanceTreesEquivalent() then
        local allSelectedInstances_2
        local Folder = Instance.new("Folder")
        v4 = nil
        v5 = nil

        for i, j in a1, v4, v5 do
            allSelectedInstances_2 = j.allSelectedInstances

            if #allSelectedInstances_2 ~= 0 then
                for k, n in allSelectedInstances_2 do
                    if n.Name == Constants.FOLDER_NAMES.R15ArtistIntent then
                        v1 = n

                        if v1 ~= nil then
                            if v1:IsA("Folder") then
                                for m, i5 in v1:GetChildren() do
                                    i5:Clone().Parent = Folder
                                end
                            elseif not v1:IsA("Model") then
                                v1:Clone().Parent = Folder
                            else
                                for i6, i7 in v1:GetChildren() do
                                    i7:Clone().Parent = Folder
                                end
                            end
                        end

                        break
                    end
                end

                v1 = allSelectedInstances_2[1]
            else
                v1 = nil
            end

            if v1 ~= nil then
                if v1:IsA("Folder") then
                    for i8, i9 in v1:GetChildren() do
                        i9:Clone().Parent = Folder
                    end
                elseif not v1:IsA("Model") then
                    v1:Clone().Parent = Folder
                else
                    for i10, i11 in v1:GetChildren() do
                        i11:Clone().Parent = Folder
                    end
                end
            end
        end

        v2 = Folder
    else
        v2 = synthesizeRootFromFolders(a1, Constants.FOLDER_NAMES.R15ArtistIntent, true)
        v3 = synthesizeRootFromFolders(a1, Constants.FOLDER_NAMES.R15Fixed, true)
    end

    local v6 = runValidationOnRootInstance({
        jobId = HttpService:GenerateGUID(),
        entrypointInput = a1,
        rootInstance = v2,
        r15LegacyDuplicateRoot = v3,
        uploadEnum = {bundleType = a2},
        consumerConfig = createConsumerConfigWithDefaults(a3),
        hsrAssets = {},
    })

    if getFFlagDebugAllowHRDUploadOnBundleBackend() then
        R15plusUtils.setIsBackendBundleUpload(false)
    end

    return v6
end

return v1