-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.RoduxAnalytics.Reducers.bySessionKey
-- Decompile time: 2.02 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent_4.dependencies)
local Rodux = dependencies.Rodux
local Dash = dependencies.Dash
local Parent_5 = script.Parent.Parent

require(Parent_5.AnalyticsTypes)

local SessionIdUpdated = require(Parent_5.Actions.SessionIdUpdated)
local u20 = {}

return function(a1) -- Line: 12; upvalues: Rodux (val), u20 (val), SessionIdUpdated (val), Dash (val)
    local createReducer = Rodux.createReducer
    local v1 = u20
    local v2 = {}

    v2[SessionIdUpdated.name] = function(a1, a2) -- Line: 14; upvalues: Dash (upval), u20 (upval)
        return Dash.join(
            a1 or u20,
            {[a2.payload.sessionKey] = a2.payload.sessionId}
        )
    end

    return createReducer(v1, v2)
end