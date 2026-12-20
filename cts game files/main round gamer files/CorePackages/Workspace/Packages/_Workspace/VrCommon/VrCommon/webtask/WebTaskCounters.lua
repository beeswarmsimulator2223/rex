-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.WebTaskCounters
-- Decompile time: 1.91 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = {
    create = function(a1) -- Line: 30; types: a1: function
        return {
            track = function(a1_2, a2, a3, a4) -- Line: 32; upvalues: a1 (val)
                local v1 = {source = a2, page = a3}

                if a4 then
                    v1.reason = a4
                end

                pcall(
                    a1,
                    {
                        description = "Quest Web Task launches with an auth ticket handoff",
                        eventName = ("QuestWebTask_%*"):format(a1_2),
                        backends = {"RobloxTelemetryCounter"},
                        lastUpdated = {26, 11, 13},
                    },
                    {
                        standardizedFields = {
                            Enum.TelemetryStandardizedField.AddOsInfo,
                            Enum.TelemetryStandardizedField.AddSessionInfo,
                        },
                        customFields = v1,
                    }
                )
            end,
        }
    end,
}

local function u7(a1, a2) -- Line: 56; upvalues: TelemetryService (val)
    TelemetryService:LogCounter(a1, a2, 1)
end

v1.default = {
    track = function(a1, a2, a3, a4) -- Line: 32; upvalues: u7 (val)
        local v1 = {source = a2, page = a3}

        if a4 then
            v1.reason = a4
        end

        pcall(
            u7,
            {
                description = "Quest Web Task launches with an auth ticket handoff",
                eventName = ("QuestWebTask_%*"):format(a1),
                backends = {"RobloxTelemetryCounter"},
                lastUpdated = {26, 11, 13},
            },
            {
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
                customFields = v1,
            }
        )
    end,
}

return v1