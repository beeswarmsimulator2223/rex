-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.ValidationReporter
-- Decompile time: 6.48 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local getFFlagDebugUGCValidationPrintNewStructureResults = require(Parent.flags.getFFlagDebugUGCValidationPrintNewStructureResults)
local getFFlagUGCValidationLogFailureInfo = require(Parent.flags.getFFlagUGCValidationLogFailureInfo)
local u24 = game:DefineFastInt("UGCValidationLogFailureLength", 100)

local function getRelativePath(a1, a2) -- Line: 14; types: a1: userdata, a2: userdata?
    if a2 ~= nil and a2 ~= a1 then
        local v1 = (a1:GetFullName()) .. "."
        local FullName_2 = a2:GetFullName()
        local v2 = ("instance %* is not a descendant of root %*"):format(FullName_2, (a1:GetFullName()))

        assert(string.sub(FullName_2, 1, #v1) == v1, v2)

        return (string.sub(FullName_2, #v1 + 1))
    end

    return ""
end

local u26 = {}
u26.__index = u26

function u26.new(a1, a2) -- Line: 30; upvalues: u26 (val), ValidationEnums (val); types: a1: string
    local v1 = setmetatable(
        {},
        u26
    )
    v1._testEnum = a1
    v1._status = ValidationEnums.Status.CANNOT_START
    v1._telemetryContext = ""
    v1._currentInstance = nil

    assert(a2, "ValidationReporter.new requires sharedData")

    v1._rootInstance = a2.rootInstance
    v1._failures = {}
    v1._warnings = {}

    return v1
end

function u26.begin(a1) -- Line: 45; upvalues: ValidationEnums (val)
    a1._startTime = os.clock()
    a1._status = ValidationEnums.Status.IN_PROGRESS
end

function u26.setReportingInstance(a1, a2) -- Line: 52; types: a1: table, a2: userdata?
    a1._currentInstance = a2
end

function u26.setReportingRoot(a1, a2) -- Line: 58; types: a1: table, a2: userdata
    a1._rootInstance = a2
end

function u26.setTelemetryContext(a1, a2) -- Line: 63; types: a1: table, a2: string
    a1._telemetryContext = a2
end

function u26.fail(a1, a2, a3, a4)
    -- Line: 67
    -- upvalues: ValidationEnums (val), getRelativePath (val)
    -- types: a1: table, a2: string, a3: table?, a4: userdata?
    a1._status = ValidationEnums.Status.FAIL
    table.insert(
        a1._failures,
        {
            failureStringKey = a2,
            failureStringParams = a3 or {},
            instancePath = getRelativePath(a1._rootInstance, a4 or a1._currentInstance),
        }
    )
end

function u26.warn(a1, a2, a3, a4)
    -- Line: 76
    -- upvalues: getRelativePath (val)
    -- types: a1: table, a2: string, a3: table?, a4: userdata?
    table.insert(
        a1._warnings,
        {
            failureStringKey = a2,
            failureStringParams = a3 or {},
            instancePath = getRelativePath(a1._rootInstance, a4 or a1._currentInstance),
        }
    )
end

function u26.forceError(a1, a2) -- Line: 85; types: a1: table, a2: string
    error({__forceError = true, message = a2})
end

function u26.fetchError(a1, a2) -- Line: 92; types: a1: table, a2: string
    error({__fetchError = true, message = a2})
end

function u26.err(a1, a2)
    -- Line: 96
    -- upvalues: getFFlagDebugUGCValidationPrintNewStructureResults (val), ValidationEnums (val)
    -- types: a1: table, a2: string
    if getFFlagDebugUGCValidationPrintNewStructureResults() then
        print("Reporting:", a1._testEnum, "has error:", a2)
    end

    a1._status = ValidationEnums.Status.ERROR
    a1._telemetryContext = a2
    a1._failures = {}
    a1._warnings = {}
end

function u26.complete(a1)
    -- Line: 107
    -- upvalues: ValidationEnums (val), getFFlagDebugUGCValidationPrintNewStructureResults (val)
    -- upvalues: getFFlagUGCValidationLogFailureInfo (val), u24 (val)
    local v1
    local v2 = 0

    if a1._startTime then
        v2 = 1000 * (os.clock() - a1._startTime)
    end

    if a1._status == ValidationEnums.Status.IN_PROGRESS then
        a1._status = ValidationEnums.Status.PASS
    end

    if getFFlagDebugUGCValidationPrintNewStructureResults()
        and a1._status ~= ValidationEnums.Status.PASS then
        print("Reporting:", a1._testEnum, "has status", a1._status, "in", v2)
    end

    if not getFFlagUGCValidationLogFailureInfo() or a1._status ~= ValidationEnums.Status.FAIL then
        v1 = a1
    else
        local v3 = nil
        local v4 = nil
        v1 = a1

        for i, j in a1._failures, v3, v4 do
            v1._telemetryContext = v1._telemetryContext .. j.failureStringKey .. ";"

            if j.failureStringParams then
                for k, n in j.failureStringParams do
                    v1._telemetryContext = v1._telemetryContext .. (tostring(n)) .. ";"
                end
            end
        end

        v1._telemetryContext = string.sub(v1._telemetryContext, 1, u24)
    end

    return {
        validationEnum = v1._testEnum,
        status = v1._status,
        failures = v1._failures,
        warnings = v1._warnings,
        duration = v2,
        telemetryContext = v1._telemetryContext,
    }
end

return u26