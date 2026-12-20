-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.ValidationTestWrapper
-- Decompile time: 7.37 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ValidationModuleLoader = require(Parent.validationSystem.ValidationModuleLoader)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)
local ValidationReporter = require(Parent.validationSystem.ValidationReporter)
local getFFlagDebugUGCValidationPrintNewStructureResults = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local getFFlagUGCValidationFetchErrorMethod = require(Parent.flags.getFFlagUGCValidationFetchErrorMethod)
local ValidationConstants = require(Parent.validationSystem.ValidationConstants)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local TelemetryService = game:GetService("TelemetryService")

game:DefineFastInt("SingleValidationTelemetryThrottleHundrethsPercent", 10000)

local u51 = {
    eventName = "UgcSingleValidationFinished",
    description = "Report single ugc validation result to EventIngest backend.",
    links = "https://create.roblox.com/docs/art/validation-errors",
    backends = {"EventIngest"},
}
u51.throttlingPercentage = game:GetFastInt("SingleValidationTelemetryThrottleHundrethsPercent")
u51.lastUpdated = {25, 9, 24}

local function reportSingleResult(a1, a2, a3, a4, a5)
    -- Line: 42
    -- upvalues: TelemetryService (val), u51 (val)
    -- types: a1: string, a3: string, a4: string, a5: number
    TelemetryService:LogEvent(
        u51,
        {
            customFields = {
                validationJobId = a2.jobId,
                validationSource = a2.consumerConfig.source,
                validationEnum = a1,
                status = a3,
                durationMs = a5,
                additional_info = a4,
            },
        }
    )
end

local function getMissingData(a1, a2) -- Line: 61; upvalues: FetchAllDesiredData (val); types: a2: table
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a2, v2, v3 do
        if v4[j] == nil or v4[j] == FetchAllDesiredData.DATA_FETCH_FAILURE then
            table.insert(v1, j)
        end
    end

    return v1
end

local function complete(a1, a2, a3) -- Line: 72; upvalues: reportSingleResult (val); types: a1: string
    local v1 = a3:complete()
    reportSingleResult(a1, a2, v1.status, v1.telemetryContext, v1.duration)

    return v1
end

return function(a1, a2, a3)
    -- Line: 78
    -- upvalues: ValidationModuleLoader (val), ValidationReporter (val), ValidationEnums (val), reportSingleResult (val)
    -- upvalues: getMissingData (val), ValidationConstants (val), ErrorSourceStrings (val)
    -- upvalues: getFFlagUGCValidationFetchErrorMethod (val), getFFlagDebugUGCValidationPrintNewStructureResults (val)
    -- types: a1: string, a3: table
    local v1, v2
    local u6 = ValidationModuleLoader.getValidationModule(a1)
    local u11 = ValidationReporter.new(a1, a2)
    local v3 = nil
    local v4 = nil

    for i, j in u6.prereqTests, v3, v4 do
        if a3[j] ~= ValidationEnums.Status.PASS then
            v1 = u11:complete()
            reportSingleResult(a1, a2, v1.status, v1.telemetryContext, v1.duration)

            return v1
        end
    end

    local v5 = getMissingData(a2, u6.requiredData)

    if #v5 > 0 then
        u11:err((("Missing required data: %*"):format((table.concat(v5, ", ")))))

        v4 = u11:complete()
        reportSingleResult(a1, a2, v4.status, v4.telemetryContext, v4.duration)

        return v4
    end

    if u6.isAssetQualityModule then
        v3 = a2.aqsSummaryData[a1]

        if v3 and v3.Error then
            local v6
            v4 = false

            for k, n in v3.Error do
                if u6.knownAqsUserErrors[n] == nil then
                    if table.find(ValidationConstants.AQSInternalErrorEnum, n) ~= nil and not v4 then
                        u11:fail(ErrorSourceStrings.Keys.AQSInternalError)

                        v4 = true
                        continue
                    end

                    u11:err((("Unexpected error enum %*"):format(n)))

                    v6 = u11:complete()
                    reportSingleResult(a1, a2, v6.status, v6.telemetryContext, v6.duration)

                    return v6
                else
                    u11:fail(u6.knownAqsUserErrors[n])
                end
            end

            v2 = u11:complete()
            reportSingleResult(a1, a2, v2.status, v2.telemetryContext, v2.duration)

            return v2
        end
    end

    u11:begin()

    v3 = #getMissingData(a2, u6.conditionalData)

    if v3 > 0 then
        v3 = u11:complete()
        reportSingleResult(a1, a2, v3.status, v3.telemetryContext, v3.duration)

        return v3
    end

    local success, err = pcall(function() -- Line: 133; upvalues: u6 (val), u11 (val), a2 (val)
        u6.run(u11, a2)
    end)

    if not success then
        if type(err) == "table" and err.__forceError then
            error(err.message, 0)
        end

        if getFFlagUGCValidationFetchErrorMethod() and type(err) == "table" and err.__fetchError then
            v2 = u6.shadowFlag() and not u6.fflag()

            if a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend
                and not v2 then
                error(err.message, 0)
            end

            u11:err(err.message)

            local v7 = u11:complete()
            reportSingleResult(a1, a2, v7.status, v7.telemetryContext, v7.duration)

            return v7
        end

        if getFFlagDebugUGCValidationPrintNewStructureResults() then
            print("Validation error:", err)
            print("As this is in debug mode, we will re-call the function for a full error trace: ")
            u6.run(u11, a2)
        end

        u11:err(err)
    end

    v2 = u11:complete()
    reportSingleResult(a1, a2, v2.status, v2.telemetryContext, v2.duration)

    return v2
end