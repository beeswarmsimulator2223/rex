-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Utils.checkAndSendEvent
-- Decompile time: 3.80 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local u16 = dependencies.Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))
local Logging = dependencies.Logging
local Parent = Parent_2.Parent
local SharedFlags = require(Parent.SharedFlags)
local EventStreamConstants = require(Parent_2.Constants.EventStreamConstants)
local FFlagEnableAuthAnalyticsPrintDebuggingDev = SharedFlags.FFlagEnableAuthAnalyticsPrintDebuggingDev

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: EventStreamConstants (val), Logging (val), FFlagEnableAuthAnalyticsPrintDebuggingDev (val), u16 (val)
    -- types: a1: string, a2: string, a3: table
    local v1 = {}
    a3[EventStreamConstants.EventTimingKeys.OsClock] = (tostring((os.clock())))
    a3[EventStreamConstants.EventTimingKeys.OsTime] = (tostring((os.time())))

    for k, v in pairs(a3) do
        if type(k) ~= "string" then
            Logging.warn("Failure logging " .. a2 .. ": Expected " .. k .. " to be a string key but got " .. type(k))
            return
        else
            v1[k] = v
        end
    end

    if FFlagEnableAuthAnalyticsPrintDebuggingDev then
        local v2
        local v3 = ""

        for k2, i in pairs(v1) do
            v2 = tostring(i)
            v3 = v3 .. k2 .. ": " .. v2 .. ", "
        end

        v3 = string.sub(v3, 1, -3)
        print("Emitting EventIngest " .. a2 .. ", context " .. a1 .. " with args: " .. v3)
    end

    u16:sendEventDeferred(a1, a2, v1)
end