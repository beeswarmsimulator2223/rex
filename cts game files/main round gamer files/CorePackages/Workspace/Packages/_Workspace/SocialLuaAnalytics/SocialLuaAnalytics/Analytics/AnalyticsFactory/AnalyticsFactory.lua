-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.AnalyticsFactory.AnalyticsFactory
-- Decompile time: 2.57 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local Parent = SocialLuaAnalytics.Parent
local Cryo = require(Parent.Cryo)
local createFireEvent = require(SocialLuaAnalytics.Analytics.FireEvent.createFireEvent)

require(script.Parent.Parent.Types)

return function(a1) -- Line: 34; upvalues: Cryo (val), createFireEvent (val); types: a1: table
    local infoForAllEvents = a1.infoForAllEvents

    if not infoForAllEvents then
        infoForAllEvents = {}
    end

    local function v1() -- Line: 42; upvalues: infoForAllEvents (ref)
        return infoForAllEvents
    end

    return {
        fireAnalyticsEvent = createFireEvent({
            EventStream = a1.eventLists.EventStream,
            Diag = a1.eventLists.Diag,
            Telemetry = a1.eventLists.Telemetry,
        })({
            analytics = {
                EventStream = a1.analyticsImpl.EventStream,
                Diag = a1.analyticsImpl.Diag,
                Telemetry = a1.analyticsImpl.Telemetry,
            },
            getInfoForAllEvents = v1,
            loggerImpl = a1.loggerImpl,
        }),
        updateInfoForAllEvents = function(a1) -- Line: 37; upvalues: infoForAllEvents (ref), Cryo (upval)
            infoForAllEvents = Cryo.Dictionary.join(infoForAllEvents, a1)
            return infoForAllEvents
        end,
        getInfoForAllEvents = v1,
    }
end