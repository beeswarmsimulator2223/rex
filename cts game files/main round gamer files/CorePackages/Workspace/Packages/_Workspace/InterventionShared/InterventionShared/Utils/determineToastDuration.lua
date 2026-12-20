-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Utils.determineToastDuration
-- Decompile time: 1.55 ms

local Parent = (script:FindFirstAncestor("InterventionShared")).Parent
local LocalizationService = game:GetService("LocalizationService")
local u17 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local u18 = {
    {
        threshold = 1380,
        unit = 1440,
        headingPlural = "Feature.InExperienceIntervention.Description.CannotSendDays",
        headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Day",
    },
    {
        threshold = 59,
        unit = 60,
        headingPlural = "Feature.InExperienceIntervention.Description.CannotSendHours",
        headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Hour",
    },
    {
        threshold = 1,
        unit = 1,
        headingPlural = "Feature.InExperienceIntervention.Description.CannotSend",
        headingSingle = "Feature.InExperienceIntervention.Description.CannotSend1Min",
    },
}

return function(a1) -- Line: 39; upvalues: u18 (val), u17 (val); types: a1: number
    local v1

    for i, j in u18 do
        if j.threshold <= a1 then
            v1 = math.ceil(a1 / j.unit)

            if v1 == 1 then
                return (u17:Format(j.headingSingle))
            end

            return (u17:Format(
                j.headingPlural,
                {number = v1}
            ))
        end
    end

    return ""
end