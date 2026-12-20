-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.WizardAnalytics
-- Decompile time: 1.76 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

require(AmpV2Wizard.Types)

local WizardEventNames = require(AmpV2Wizard.WizardEventNames)
local u20 = game:DefineFastInt("AmpV2WizardEventThrottleHundredthsPercent", 10000)

local function flattenParams(a1) -- Line: 27
    local v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = type(j)

        if v1 == "string" or v1 == "number" or v1 == "boolean" then
            v2[i] = j
        end
    end

    return v2
end

local function makeConfig(a1) -- Line: 43; upvalues: u20 (val); types: a1: string
    return {
        description = "AMP v2 wizard funnel events",
        eventName = a1,
        backends = {"EventIngest"},
        throttlingPercentage = u20,
        lastUpdated = {2026, 8, 19},
    }
end

local v1 = {
    flattenParams = flattenParams,
    createSendWizardEvent = function(a1) -- Line: 53; upvalues: makeConfig (val), flattenParams (val), WizardEventNames (val)
        return function(a1_2, a2)
            -- Line: 54
            -- upvalues: a1 (val), makeConfig (upval), flattenParams (upval), WizardEventNames (upval)
            -- types: a1_2: string
            a1:logRobloxTelemetryEvent(makeConfig(a1_2), nil, flattenParams(a2), WizardEventNames.CONTEXT)
        end
    end,
}
local default = LoggingProtocol.default

function v1.default(a1, a2)
    -- Line: 54
    -- upvalues: default (val), makeConfig (val), flattenParams (val), WizardEventNames (val)
    -- types: a1: string
    default:logRobloxTelemetryEvent(makeConfig(a1), nil, flattenParams(a2), WizardEventNames.CONTEXT)
end

return v1