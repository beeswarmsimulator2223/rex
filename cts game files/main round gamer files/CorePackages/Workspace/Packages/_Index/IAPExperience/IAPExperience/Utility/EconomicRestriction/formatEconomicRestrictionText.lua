-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.EconomicRestriction.formatEconomicRestrictionText
-- Decompile time: 2.35 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local Parent = IAPExperience.Parent
local getEconomicRestrictionLocalizedLabel = require(IAPExperience.Utility.EconomicRestriction.getEconomicRestrictionLocalizedLabel)
local default = require(Parent.LoggingProtocol).default
local EconomicRestrictionsPromptShownCounter = (require(IAPExperience.Generic.Events.PurchaseErrorPromptCounter)).EconomicRestrictionsPromptShownCounter
local logger = require(IAPExperience.Utility.logger)
local getAppContext = require(IAPExperience.Utility.getAppContext)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: default (val), EconomicRestrictionsPromptShownCounter (val), getAppContext (val), logger (val)
    -- upvalues: getEconomicRestrictionLocalizedLabel (val)
    -- types: a1: table, a2: table, a3: boolean
    local timeoutMinutes = a2.timeoutMinutes
        or a2.expirationTimeInMinutes or a2.ExpirationTimeInMinutes
    local violationType = a2.violationType or a2.failureReason or a2.FailureReason

    default:logRobloxTelemetryCounter(
        EconomicRestrictionsPromptShownCounter,
        1,
        {violationType = tostring(violationType), appContext = getAppContext()}
    )

    if timeoutMinutes and violationType then
        local v1 = getEconomicRestrictionLocalizedLabel(a1, violationType)
        local v2 = math.ceil(timeoutMinutes / 60)

        if not (v2 >= 24) then
            local economicRestrictionBaseTextHoursGeneral = if not a3 then
                a1.economicRestrictionBaseTextHours
            else
                a1.economicRestrictionBaseTextHoursGeneral
            return (economicRestrictionBaseTextHoursGeneral:gsub("{hour}", (tostring(v2)))):gsub("{violation}", v1)
        end

        local v3 = math.ceil(v2 / 24)
        local economicRestrictionBaseTextDaysGeneral = if not a3 then
            a1.economicRestrictionBaseTextDays
        else
            a1.economicRestrictionBaseTextDaysGeneral

        return (economicRestrictionBaseTextDaysGeneral:gsub("{day}", (tostring(v3)))):gsub("{violation}", v1)
    end

    logger.error({
        error = "Timeout and violationType is required for economic restriction text. Showing unknown error.",
        timeoutMinutes = timeoutMinutes,
        violationType = violationType,
    })

    return a1.unknownText
end