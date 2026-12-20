-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
-- Decompile time: 2.01 ms

local Parent = script.Parent.Parent.Parent.Parent
local Dash = require(Parent.Dash)

require(script.Parent.Parent.Types)

local getEventInfo = require(script.Parent.getEventInfo)
local optionallyLog = require(script.Parent.optionallyLog)
local reportCounter = require(script.Parent.reportCounter)

local function u29(a1) -- Line: 12
    local name = a1.name
    local v1 = a1.count and tostring(a1.count) or "1"

    return "Fired diagCounter: " .. name .. ", count: " .. v1
end

return function(a1)
    -- Line: 19
    -- upvalues: Dash (val), getEventInfo (val), optionallyLog (val), u29 (val), reportCounter (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 24
        -- upvalues: Dash (upval), getEventInfo (upval), a1 (val), optionallyLog (upval), u29 (upval)
        -- upvalues: reportCounter (upval)
        return Dash.pipe(getEventInfo(a1.eventList), optionallyLog(a1.loggerImpl, u29), reportCounter(a1.diagImpl))(a1_2)
    end
end