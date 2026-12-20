-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.createLeaderboardStore
-- Decompile time: 3.32 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent

require(Parent.Signals)

local createSignalMap = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap
require(Parent_2.LeaderboardStoreTypes)

local LeaderboardStore = require(Parent_2.LeaderboardStore)

return function(a1, a2)
    -- Line: 22
    -- upvalues: LeaderboardStore (val), createSignalMap (val)
    -- types: a1: userdata?, a2: userdata?
    return function() -- Line: 23; upvalues: a1 (val), a2 (val), LeaderboardStore (upval), createSignalMap (upval)
        local Teams = if not a1 then game:GetService("Teams") else a1
        local Players = if not a2 then game:GetService("Players") else a2
        local u21 = LeaderboardStore.new(Teams, Players)

        return {
            getGameStatsList = function() -- Line: 30; upvalues: u21 (ref), createSignalMap (upval)
                if not u21 then
                    return createSignalMap()
                end

                return u21:getGameStatsList()
            end,
            getTeamList = function() -- Line: 36; upvalues: u21 (ref), createSignalMap (upval)
                if not u21 then
                    return createSignalMap()
                end

                return u21:getTeamList()
            end,
            getTeamPlayerList = function(a1, a2) -- Line: 42; upvalues: u21 (ref), createSignalMap (upval)
                if not u21 then
                    return createSignalMap()
                end

                return u21:getTeamPlayerList(a1, a2)
            end,
            getPlayerEntry = function(a1, a2) -- Line: 48; upvalues: u21 (ref); types: a1: userdata
                if not u21 then
                    return nil
                end

                return (u21:getPlayerEntry(a1, a2))
            end,
            cleanUp = function() -- Line: 56; upvalues: u21 (ref)
                u21:destroy()

                u21 = nil
            end,
        }
    end
end