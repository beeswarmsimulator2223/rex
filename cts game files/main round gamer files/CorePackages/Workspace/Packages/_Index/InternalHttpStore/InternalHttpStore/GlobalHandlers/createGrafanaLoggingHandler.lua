-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.GlobalHandlers.createGrafanaLoggingHandler
-- Decompile time: 0.73 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local GreenlistedEndpointsForLogging = require(Parent.Http).Logger.GreenlistedEndpointsForLogging

require(Parent_2.HttpStoreTypes)

return function(a1) -- Line: 13; upvalues: Signals (val), GreenlistedEndpointsForLogging (val)
    return Signals.createEffect(function(a1_2) -- Line: 14; upvalues: a1 (val), GreenlistedEndpointsForLogging (upval)
        local v1 = a1(a1_2)

        if v1.status == "Success" then
            GreenlistedEndpointsForLogging.sendStatusCodeCounter(v1.config.Url, v1.response.StatusCode)
        end
    end)
end