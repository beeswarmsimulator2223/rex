-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.fireTelemetry
-- Decompile time: 14.23 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local Cryo = require(Parent.Cryo)
local Dash = require(Parent.Dash)
local SupportedTelemetryBackends = require(SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends)

require(SocialLuaAnalytics.Analytics.Enums.Contexts)
require(script.Parent.Parent.Types)

local u28 = nil

local function getDefaultTelemetryService() -- Line: 14; upvalues: u28 (ref)
    if u28 == nil then
        u28 = game:GetService("TelemetryService")
    end

    return u28
end

local function v1(a1, a2) -- Line: 21; upvalues: Cryo (val), Dash (val); types: a2: string
    return function(a1_2, a2_2, a3, a4) -- Line: 22; upvalues: a1 (val), Cryo (upval), a2 (val), Dash (upval)
        if a1 then
            local v1 = (if type(a2_2) == "string" then
                {value = a2_2}
            else
                if type(a2_2) ~= "number" then a2_2 else {value = a2_2})
                or {}
            local v2 = a3 or {}
            local v3 = Cryo.Dictionary.join(a1_2, v1, v2)

            if a4 then
                v3.ctx = a4
            end

            v3.telemetryPipeline = a2
            a1:info((Dash.pretty(v3)))
        end
    end
end

return function(a1)
    -- Line: 43
    -- upvalues: Cryo (val), Dash (val), u28 (ref), SupportedTelemetryBackends (val)
    -- types: a1: table
    return function(a1_2, a2, a3, a4)
        -- Line: 65
        -- upvalues: a1 (val), Cryo (upval), Dash (upval), u28 (upval), SupportedTelemetryBackends (upval)
        -- types: a3: table?
        local links, telemetryServiceImpl, throttlingThousandths, v1, v2, v3, v4, v5, v6, v7, v8, v9
        local defaults = a1.eventList.defaults
        local v10 = a1.eventList[a1_2]
        local u16 = if not (a1.shouldUseTelemetryService == true) then
            "LoggingProtocol"
        else
            "TelemetryService"
        local loggerImpl = a1.loggerImpl

        local function v11(a1, a2, a3, a4)
            -- Line: 22
            -- upvalues: loggerImpl (val), Cryo (upval), u16 (val), Dash (upval)
            if loggerImpl then
                local v1 = (if type(a2) == "string" then
                    {value = a2}
                else
                    if type(a2) ~= "number" then a2 else {value = a2})
                    or {}
                local v2 = a3 or {}
                local v3 = Cryo.Dictionary.join(a1, v1, v2)

                if a4 then
                    v3.ctx = a4
                end

                v3.telemetryPipeline = u16
                loggerImpl:info((Dash.pretty(v3)))
            end
        end

        if not v9 then
            telemetryServiceImpl = nil
        else
            telemetryServiceImpl = a1.telemetryServiceImpl

            if not telemetryServiceImpl then
                if u28 == nil then
                    u28 = game:GetService("TelemetryService")
                end

                telemetryServiceImpl = u28
            end
        end

        local backendsList = v10.backendsList
        local v12 = nil
        local v13 = nil
        local v14, v15 = a2, a1_2

        for i, j in backendsList, v12, v13 do
            v1 = j.incrementValue or 1
            v2 = if not j.overrideName then v15 else j.overrideName(v14)
            throttlingThousandths = j.throttlingThousandths
                or v10.throttlingThousandths or defaults.throttlingThousandths
            v3 = {eventName = v2}
            v3.backends = {j.type}
            v3.throttlingPercentage = math.clamp(throttlingThousandths, 0, 10000)
            v3.lastUpdated = v10.lastUpdated
            v3.description = v10.description
            links = v10.links or defaults.links
            v3.links = links
            v4 = {}

            if a1.getInfoForAllEvents then
                v6 = a1.getInfoForAllEvents()
                v4 = Cryo.Dictionary.join(v4, v6)
            end

            if not j.format then
                if j.dynamicCustomFields and v14 then
                    for k, n in j.dynamicCustomFields do
                        if v14[k] then
                            v4[k] = (n(v14[k]))
                        end
                    end
                end

                if j.staticCustomFields then
                    v4 = Cryo.Dictionary.join(v4, j.staticCustomFields)
                end
            else
                assert(j.dynamicCustomFields == nil, "Cannot use dynamicCustomFields with format")
                assert(j.staticCustomFields == nil, "Cannot use staticCustomFields with format")

                v7 = v5 or {}
                v4 = j.format(v14, v7)
            end

            if j.type ~= SupportedTelemetryBackends.Points then
                if j.type == SupportedTelemetryBackends.RobloxTelemetryStat then
                    if v14 and v14.statValue then
                        if not v9 then
                            a1.telemetryImpl:logRobloxTelemetryStat(v3, v14.statValue, v4)
                        else
                            telemetryServiceImpl:LogStat(
                                v3,
                                {standardizedFields = j.standardizedFields, customFields = v4},
                                v14.statValue
                            )
                        end

                        v11(v3, v14.statValue, v4)
                        continue
                    end

                    v3.backends = {SupportedTelemetryBackends.RobloxTelemetryCounter}
                    v3.eventName = v15 .. "MissingStatValue"

                    if not v9 then
                        a1.telemetryImpl:logRobloxTelemetryCounter(v3, v1, v4)
                    else
                        telemetryServiceImpl:LogCounter(
                            v3,
                            {standardizedFields = j.standardizedFields, customFields = v4},
                            v1
                        )
                    end

                    v11(v3, v1, v4)

                    return
                end

                if j.type == SupportedTelemetryBackends.RobloxTelemetryCounter then
                    if not v9 then
                        a1.telemetryImpl:logRobloxTelemetryCounter(v3, v1, v4)
                    else
                        telemetryServiceImpl:LogCounter(
                            v3,
                            {standardizedFields = j.standardizedFields, customFields = v4},
                            v1
                        )
                    end

                    v11(v3, v1, v4)
                elseif j.type == SupportedTelemetryBackends.EventIngest then
                    if not v9 then
                        a1.telemetryImpl:logRobloxTelemetryEvent(v3, j.standardizedFields, v4, v8 or v4.eventContext)
                    else
                        telemetryServiceImpl:LogEvent(
                            v3,
                            {
                                eventContext = v8 or v4.eventContext,
                                standardizedFields = j.standardizedFields,
                                customFields = v4,
                            }
                        )
                    end

                    v11(v3, v14, v4, v8 or v4.eventContext)
                end
            else
                a1.telemetryImpl:logRobloxTelemetryEvent(v3, j.standardizedFields, v4)
                v11(v3, j.standardizedFields, v4)
            end
        end
    end
end