-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.dev.createMockLeaderboardStore
-- Decompile time: 11.74 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local createSignalMap = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap

require(Parent_2.LeaderboardStoreTypes)

return function() -- Line: 19; upvalues: Signals (val), createSignalMap (val)
    return function() -- Line: 20; upvalues: Signals (upval), createSignalMap (upval)
        local Team = Instance.new("Team")
        Team.Name = "Neutral"
        local Team_2 = Instance.new("Team")
        Team_2.Name = "Team 1"
        local Team_3 = Instance.new("Team")
        Team_3.Name = "Team 2"
        local v1 = {
            Name = "player1",
            Team = Team_2,
            UserId = math.random(1, 1234567890),
            leaderstats = {stat1 = {Value = 100}, stat2 = {Value = 200}},
        }
        local v2 = {order = Signals.createSignal(1), stats = createSignalMap()}

        v2.stats.setData("stat1", Signals.createSignal(v1.leaderstats.stat1.Value), false)
        v2.stats.setData("stat2", Signals.createSignal(v1.leaderstats.stat2.Value), false)

        local v3 = {
            Name = "player2",
            Team = Team_2,
            UserId = math.random(1, 1234567890),
            leaderstats = {stat1 = {Value = 30}, stat2 = {Value = 40}},
        }
        local v4 = {order = Signals.createSignal(2), stats = createSignalMap()}

        v4.stats.setData("stat1", Signals.createSignal(v3.leaderstats.stat1.Value), false)
        v4.stats.setData("stat2", Signals.createSignal(v3.leaderstats.stat2.Value), false)

        local v5 = {
            Name = "player3",
            Team = Team_3,
            UserId = math.random(1, 1234567890),
            leaderstats = {stat1 = {Value = 500}, stat2 = {Value = 600}},
        }
        local v6 = {order = Signals.createSignal(1), stats = createSignalMap()}

        v6.stats.setData("stat1", Signals.createSignal(v5.leaderstats.stat1.Value), false)
        v6.stats.setData("stat2", Signals.createSignal(v5.leaderstats.stat2.Value), false)

        local v7 = {
            Name = "player4",
            Team = Team_3,
            UserId = math.random(1, 1234567890),
            leaderstats = {stat1 = {Value = 70}, stat2 = {Value = 80}},
        }
        local v8 = {order = Signals.createSignal(2), stats = createSignalMap()}

        v8.stats.setData("stat1", Signals.createSignal(v7.leaderstats.stat1.Value), false)
        v8.stats.setData("stat2", Signals.createSignal(v7.leaderstats.stat2.Value), false)

        local v9 = {
            Name = "player5",
            UserId = math.random(1, 1234567890),
            leaderstats = {stat1 = {Value = 90}, stat2 = {Value = 100}},
        }
        local v10 = {order = Signals.createSignal(1), stats = createSignalMap()}

        v10.stats.setData("stat1", Signals.createSignal(v9.leaderstats.stat1.Value), false)
        v10.stats.setData("stat2", Signals.createSignal(v9.leaderstats.stat2.Value), false)

        local u198 = createSignalMap()
        u198.setData(v1, v2, false)
        u198.setData(v3, v4, false)
        u198.setData(v5, v6, false)
        u198.setData(v7, v8, false)
        u198.setData(v9, v10, false)

        local u225 = createSignalMap()
        local u227 = createSignalMap()

        u227.setData(
            "Neutral",
            {
                name = Signals.createSignal("Neutral"),
                color = Signals.createSignal(Color3.fromRGB(0, 0, 0)),
                order = Signals.createSignal(1),
                stats = createSignalMap(),
                players = createSignalMap(),
            },
            false
        )

        local v11 = u227.getData("Neutral", false)
        v11.players.setData(v9, v9.UserId, false)
        v11.stats.setData("stat1", Signals.createSignal(v9.leaderstats.stat1.Value), false)
        v11.stats.setData("stat2", Signals.createSignal(v9.leaderstats.stat2.Value), false)

        u227.setData(
            Team_2,
            {
                name = Signals.createSignal("Team 1"),
                color = Signals.createSignal(Color3.fromRGB(255, 0, 0)),
                order = Signals.createSignal(2),
                stats = createSignalMap(),
                players = createSignalMap(),
            },
            false
        )

        local v12 = u227.getData(Team_2, false)
        v12.players.setData(v1, v1.UserId, false)
        v12.players.setData(v3, v3.UserId, false)
        v12.stats.setData("stat1", Signals.createSignal(v1.leaderstats.stat1.Value + v3.leaderstats.stat1.Value), false)
        v12.stats.setData("stat2", Signals.createSignal(v1.leaderstats.stat2.Value + v3.leaderstats.stat2.Value), false)

        u227.setData(
            Team_3,
            {
                name = Signals.createSignal("Team 2"),
                color = Signals.createSignal(Color3.fromRGB(0, 255, 0)),
                order = Signals.createSignal(3),
                stats = createSignalMap(),
                players = createSignalMap(),
            },
            false
        )

        local v13 = u227.getData(Team_3, false)
        v13.players.setData(v5, v5.UserId, false)
        v13.players.setData(v7, v7.UserId, false)
        v13.stats.setData("stat1", Signals.createSignal(v5.leaderstats.stat1.Value + v7.leaderstats.stat1.Value), false)
        v13.stats.setData("stat2", Signals.createSignal(v5.leaderstats.stat2.Value + v7.leaderstats.stat2.Value), false)

        local u428 = createSignalMap()
        u428.setData("Neutral", u227.getData("Neutral", false), false)
        u428.setData(Team_2, u227.getData(Team_2, false), false)
        u428.setData(Team_3, u227.getData(Team_3, false), false)

        return {
            getGameStatsList = function() -- Line: 207; upvalues: u225 (ref)
                return u225
            end,
            getTeamList = function() -- Line: 210; upvalues: u428 (ref)
                return u428
            end,
            getTeamPlayerList = function(a1, a2) -- Line: 213; upvalues: u227 (ref)
                return u227.getData(a1, false).players
            end,
            getPlayerEntry = function(a1) -- Line: 217; upvalues: u198 (ref); types: a1: userdata
                return (u198.getData(a1, false))
            end,
            cleanUp = function() -- Line: 220; upvalues: u225 (ref), u428 (ref), u227 (ref), u198 (ref)
                u225 = nil
                u428 = nil
                u227 = nil
                u198 = nil
            end,
        }
    end
end