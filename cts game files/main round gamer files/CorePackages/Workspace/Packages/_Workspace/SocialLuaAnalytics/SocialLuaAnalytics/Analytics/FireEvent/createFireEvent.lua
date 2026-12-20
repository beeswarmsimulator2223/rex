-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.createFireEvent
-- Decompile time: 8.57 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local fireEventStream = require(script.Parent.fireEventStream)
local fireDiag = require(script.Parent.fireDiag)
local fireTelemetry = require(script.Parent.fireTelemetry)

require(script.Parent.Parent.Types)

local FFlagPymkCarouselExtendProps = (require(Parent.SharedFlags)).FFlagPymkCarouselExtendProps

local function setupFireEvent(a1, a2)
    -- Line: 28
    -- upvalues: fireEventStream (val), FFlagPymkCarouselExtendProps (val), fireDiag (val), fireTelemetry (val)
    -- types: a1: table, a2: table
    local u20 = if not a1.analytics.EventStream or not a2.EventStream then
        nil
    else
        fireEventStream({
            eventStreamImpl = a1.analytics.EventStream,
            eventList = a2.EventStream,
            infoForAllEvents = a1.infoForAllEvents,
            getInfoForAllEvents = a1.getInfoForAllEvents,
            loggerImpl = a1.loggerImpl,
            context = if not FFlagPymkCarouselExtendProps then nil else a1.context,
        })
    local u37 = if not a1.analytics.Diag or not a2.Diag then
        nil
    else
        fireDiag({
            diagImpl = a1.analytics.Diag,
            eventList = a2.Diag,
            loggerImpl = a1.loggerImpl,
        })
    local u53 = if not a1.analytics.Telemetry or not a2.Telemetry then
        nil
    else
        fireTelemetry({
            telemetryImpl = a1.analytics.Telemetry,
            eventList = a2.Telemetry,
            getInfoForAllEvents = a1.getInfoForAllEvents,
            loggerImpl = a1.loggerImpl,
        })

    return function(a1, a2_2) -- Line: 57; upvalues: u37 (val), a2 (val), u20 (val), u53 (val)
        if u37 and a2.Diag and a2.Diag[a1] then
            u37(a1, a2_2)
        end

        if u20 and a2.EventStream and a2.EventStream[a1] then
            u20(a1, a2_2)
        end

        if u53 and a2.Telemetry and a2.Telemetry[a1] then
            u53(a1, a2_2)
        end

        return a1, a2_2
    end
end

return function(a1) -- Line: 78; upvalues: setupFireEvent (val); types: a1: table
    return function(a1_2) -- Line: 79; upvalues: setupFireEvent (upval), a1 (val); types: a1_2: table
        return (setupFireEvent(a1_2, a1))
    end
end