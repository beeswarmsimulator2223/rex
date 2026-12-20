-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.GlobalHandlers.createNetworkStatsHandler
-- Decompile time: 0.76 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local NetworkProfiler = (require(Parent.Http)).NetworkProfiler

require(Parent_2.HttpStoreTypes)

return function(a1) -- Line: 13; upvalues: Signals (val), NetworkProfiler (val)
    return Signals.createEffect(function(a1_2) -- Line: 14; upvalues: a1 (val), NetworkProfiler (upval)
        local v1 = a1(a1_2)

        if v1.status == "Success" then
            local response = v1.response

            if response.Stats then
                local Stats = response.Stats
                NetworkProfiler:track({
                    queued = Stats.DurationInQueue or 0,
                    nameLookup = Stats.DurationNameLookup or -1,
                    connect = Stats.DurationConnect or -1,
                    sslHandshake = Stats.DurationSSLHandshake or -1,
                    makeRequest = Stats.DurationMakeRequest or -1,
                    receiveResponse = Stats.DurationReceiveResponse or -1,
                })
            end
        end
    end)
end