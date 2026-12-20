-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.createHttpStore
-- Decompile time: 3.23 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local FFlagDisableLegacyReportToDiag = require(Parent.SharedFlags.FFlagDisableLegacyReportToDiag)
local HttpSessionTracker = require(Parent_2.HttpSessionTracker)
local createFetchSignal = require(Parent_2.createFetchSignal)
local createCancelRequestHandler = require(Parent_2.GlobalHandlers.createCancelRequestHandler)
local createNetworkStatsHandler = require(Parent_2.GlobalHandlers.createNetworkStatsHandler)
local createGrafanaLoggingHandler = require(Parent_2.GlobalHandlers.createGrafanaLoggingHandler)

require(Parent_2.HttpStoreTypes)

local u31 = {}

return function()
    -- Line: 32
    -- upvalues: u31 (ref), createFetchSignal (val), createCancelRequestHandler (val)
    -- upvalues: FFlagDisableLegacyReportToDiag (val), createNetworkStatsHandler (val)
    -- upvalues: createGrafanaLoggingHandler (val), Signals (val), HttpSessionTracker (val)
    return {
        fetch = function(a1, a2)
            -- Line: 34
            -- upvalues: u31 (upval), createFetchSignal (upval), createCancelRequestHandler (upval)
            -- upvalues: FFlagDisableLegacyReportToDiag (upval), createNetworkStatsHandler (upval)
            -- upvalues: createGrafanaLoggingHandler (upval), Signals (upval)
            -- types: a1: string?
            if a1 and u31[a1] then
                return u31[a1].getFetchSignal, u31[a1].cancelRequest
            end

            local v1, u14 = createFetchSignal(a2)
            local u18 = createCancelRequestHandler(v1)
            local u23 = if not FFlagDisableLegacyReportToDiag then createNetworkStatsHandler(u18) else nil
            local u27 = createGrafanaLoggingHandler(u18)

            local function v2() -- Line: 58; upvalues: u23 (val), u27 (val), u14 (val)
                if u23 then
                    u23()
                end

                u27()
                u14()
            end

            if a1 then
                local u37 = Signals.createEffect(function(a1_2)
                    -- Line: 67
                    -- upvalues: u18 (ref), u31 (upval), a1 (val)
                    local v1 = u18(a1_2)

                    if v1.status == "Success" or v1.status == "Failed" then
                        u31[a1] = nil
                    end
                end)

                function v2() -- Line: 74; upvalues: u37 (val), u23 (val), u27 (val), u14 (val), u31 (upval), a1 (val)
                    u37()

                    if u23 then
                        u23()
                    end

                    u27()
                    u14()

                    u31[a1] = nil
                end

                u31[a1] = {getFetchSignal = u18, cancelRequest = v2}
            end

            local v3 = u18

            return v3, v2
        end,
        cancelAll = function() -- Line: 89; upvalues: u31 (upval), HttpSessionTracker (upval)
            for i, j in u31 do
                j.cancelRequest()
            end

            u31 = {}
            HttpSessionTracker.cancelAll()
        end,
    }
end