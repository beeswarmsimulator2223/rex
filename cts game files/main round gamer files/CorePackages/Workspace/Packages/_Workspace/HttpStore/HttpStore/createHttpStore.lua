-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.createHttpStore
-- Decompile time: 2.64 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local InternalHttpStore = require(Parent.InternalHttpStore)

require(Parent.Signals)

local createErrorStatusHandler = require(Parent_2.Handlers.createErrorStatusHandler)
local GetHttpStore = InternalHttpStore.GetHttpStore

require(Parent_2.Types)

local HttpSessionTracker = require(Parent_2.HttpSessionTracker)

return function(a1, a2)
    -- Line: 25
    -- upvalues: GetHttpStore (val), HttpSessionTracker (val), createErrorStatusHandler (val)
    local u4 = GetHttpStore(a2)
    local u5 = {}

    return {
        fetch = function(a1_2, a2)
            -- Line: 30
            -- upvalues: HttpSessionTracker (upval), u5 (val), u4 (val), createErrorStatusHandler (upval), a1 (val)
            -- types: a1_2: string
            local v1 = HttpSessionTracker.currentSession()

            if u5[v1] == nil then
                u5[v1] = {}
            end

            local v2, v3 = u4.fetch(a1_2, a2)
            v2 = createErrorStatusHandler(a1)(v2)
            local v4 = u5[v1]
            v4[a1_2] = {getFetchSignal = v2, cancelRequest = v3}

            return v2, v3
        end,
        cancelAll = function() -- Line: 46; upvalues: HttpSessionTracker (upval), u5 (val)
            local v1 = HttpSessionTracker.currentSession()

            if u5[v1] then
                for i, j in u5[v1] do
                    j.cancelRequest()
                end
            end

            u5[v1] = nil
            HttpSessionTracker.cancelAll()

            u5[(HttpSessionTracker.currentSession())] = {}
        end,
    }
end