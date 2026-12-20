-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.FireEvent.fireDiagCounter
-- Decompile time: 1.03 ms

require(script.Parent.Types)

local getEventInfo = require(script.Parent.getEventInfo)
local optionallyLog = require(script.Parent.optionallyLog)
local compose = require(script.Parent.Parent.Parent.RoduxTools.compose)
local reportCounter = require(script.Parent.reportCounter)

local function u28(a1) -- Line: 8
    local name = a1.name
    local v1 = a1.count and tostring(a1.count) or "1"

    return "Fired diagCounter: " .. name .. ", count: " .. v1
end

return function(a1)
    -- Line: 15
    -- upvalues: compose (val), reportCounter (val), optionallyLog (val), u28 (val), getEventInfo (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 16
        -- upvalues: compose (upval), reportCounter (upval), a1 (val), optionallyLog (upval), u28 (upval)
        -- upvalues: getEventInfo (upval)
        return compose(reportCounter(a1.diagImpl), optionallyLog(a1.loggerImpl, u28), getEventInfo(a1.eventList))(a1_2)
    end
end