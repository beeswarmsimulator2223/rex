-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.createTeamStore
-- Decompile time: 9.35 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local createSignalMap = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap

require(script.Parent.LeaderboardStoreTypes)

return function(a1, a2) -- Line: 40; upvalues: createSignalMap (val), Signals (val); types: a2: userdata?
    local v1, v2, v3, v4, v5
    local u2 = {}
    local u10 = createSignalMap()
    local u12 = createSignalMap()
    local u13 = {}

    if a1 ~= "Neutral" then
        v1, v2 = Signals.createSignal(a1.Name)
        v3 = v1
        local u43 = v2
        v1, v2 = Signals.createSignal(a1.TeamColor.Color)
        v4 = v1
        local u51 = v2
        v1, v2 = Signals.createSignal(a1.ChildOrder)
        v5 = v1
        local u58 = v2
        u2.teamPropChanged = a1.Changed:Connect(function(a1_2)
            -- Line: 72
            -- upvalues: u43 (ref), a1 (val), u51 (ref), u58 (ref)
            -- types: a1_2: string
            if a1_2 == "Name" then
                u43(a1.Name)
                return
            end

            if a1_2 == "TeamColor" then
                u51(a1.TeamColor.Color)
                return
            end

            if a1_2 == "ChildOrder" then
                u58(a1.ChildOrder)
            end
        end)
    else
        local Neutral, Neutral_2 = Signals.createSignal("Neutral")
        v3 = Neutral
        v1, v2 = Signals.createSignal(BrickColor.White().Color)
        v4 = v1
        v1, v2 = Signals.createSignal(1000)
        v5 = v1
    end

    local function updateAllStats() -- Line: 108; upvalues: u13 (ref), Signals (upval), u12 (val), u10 (val)
        local v1

        for k, v in pairs(u13) do
            v1 = Signals.createComputed(function(a1) -- Line: 85; upvalues: u12 (upval), v (val), k (val)
                local v1 = nil
                local v2 = u12.getAllData(a1)

                if typeof(v2) == "table" then
                    local v3

                    for k2, i in pairs(v2) do
                        v3 = v(k2, k, a1)

                        if v3 and type(v3) == "number" then
                            v1 = if not v1 then v3 else v1 + v3
                        end
                    end
                end

                return v1
            end)
            u10.setData(k, v1, false)

            u13[k] = v
        end
    end

    return {
        getName = v3,
        getColor = v4,
        getOrder = v5,
        getStats = u10,
        getPlayers = u12,
        updateStat = function(a1, a2)
            -- Line: 84
            -- upvalues: Signals (upval), u12 (val), u10 (val), u13 (ref)
            -- types: a1: string, a2: function
            u10.setData(
                a1,
                Signals.createComputed(function(a1_2) -- Line: 85; upvalues: u12 (upval), a2 (val), a1 (val)
                    local v1 = nil
                    local v2 = u12.getAllData(a1_2)

                    if typeof(v2) == "table" then
                        local v3

                        for k, v in pairs(v2) do
                            v3 = a2(k, a1, a1_2)

                            if v3 and type(v3) == "number" then
                                v1 = if not v1 then v3 else v1 + v3
                            end
                        end
                    end

                    return v1
                end),
                false
            )

            u13[a1] = a2
        end,
        removeStat = function(a1) -- Line: 115; upvalues: u10 (val), u13 (ref); types: a1: string
            u10.removeData(a1, false)

            u13[a1] = nil
        end,
        addPlayer = function(a1) -- Line: 122; upvalues: u12 (val), u13 (ref), Signals (upval), u10 (val); types: a1: userdata
            local v1
            u12.setData(a1, a1.UserId, false)

            for k, v in pairs(u13) do
                v1 = Signals.createComputed(function(a1) -- Line: 85; upvalues: u12 (upval), v (val), k (val)
                    local v1 = nil
                    local v2 = u12.getAllData(a1)

                    if typeof(v2) == "table" then
                        local v3

                        for k2, i in pairs(v2) do
                            v3 = v(k2, k, a1)

                            if v3 and type(v3) == "number" then
                                v1 = if not v1 then v3 else v1 + v3
                            end
                        end
                    end

                    return v1
                end)
                u10.setData(k, v1, false)

                u13[k] = v
            end
        end,
        removePlayer = function(a1) -- Line: 128; upvalues: u12 (val), u13 (ref), Signals (upval), u10 (val); types: a1: userdata
            local v1
            u12.removeData(a1, false)

            for k, v in pairs(u13) do
                v1 = Signals.createComputed(function(a1) -- Line: 85; upvalues: u12 (upval), v (val), k (val)
                    local v1 = nil
                    local v2 = u12.getAllData(a1)

                    if typeof(v2) == "table" then
                        local v3

                        for k2, i in pairs(v2) do
                            v3 = v(k2, k, a1)

                            if v3 and type(v3) == "number" then
                                v1 = if not v1 then v3 else v1 + v3
                            end
                        end
                    end

                    return v1
                end)
                u10.setData(k, v1, false)

                u13[k] = v
            end
        end,
        destroy = function() -- Line: 134; upvalues: u2 (ref), u13 (ref)
            for k, v in pairs(u2) do
                if v.Disconnect then
                    v:Disconnect()
                end
            end

            u2 = {}
            u13 = {}
        end,
    }
end