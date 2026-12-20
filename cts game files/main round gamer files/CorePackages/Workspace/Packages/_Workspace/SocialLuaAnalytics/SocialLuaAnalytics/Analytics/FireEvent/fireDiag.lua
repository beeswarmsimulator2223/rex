-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.fireDiag
-- Decompile time: 2.58 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local Dash = require(Parent.Dash)

require(script.Parent.Parent.Types)

local getEventInfo = require(script.Parent.getEventInfo)
local optionallyLog = require(script.Parent.optionallyLog)
local reportDiagEvent = require(script.Parent.reportDiagEvent)
local getFormattedDiagEventInfo = require(script.Parent.getFormattedDiagEventInfo)

local function u35(a1) -- Line: 13
    return (("Fired Diag %*: %*, %*"):format(a1.type, a1.name, a1.value))
end

return function(a1)
    -- Line: 17
    -- upvalues: Dash (val), getEventInfo (val), getFormattedDiagEventInfo (val), reportDiagEvent (val)
    -- upvalues: optionallyLog (val), u35 (val)
    -- types: a1: table
    return function(a1_2, a2)
        -- Line: 18
        -- upvalues: Dash (upval), getEventInfo (upval), a1 (val), getFormattedDiagEventInfo (upval)
        -- upvalues: reportDiagEvent (upval), optionallyLog (upval), u35 (upval)
        return Dash.pipe(getEventInfo(a1.eventList), getFormattedDiagEventInfo(), reportDiagEvent(a1.diagImpl), optionallyLog(a1.loggerImpl, u35))(a1_2, a2)
    end
end