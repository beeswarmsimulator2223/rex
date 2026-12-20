-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetInServerPlayersStore
-- Decompile time: 4.47 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local BlockingUtility = require(Parent.BlockingUtility)
local Signals = require(Parent.Signals)
local getLocalUserId = require(FriendsChat.Utils.getLocalUserId)
local createInServerPlayersStore = require(script.createInServerPlayersStore)
local Players = game:GetService("Players")

local function connectUserIds(a1, a2) -- Line: 14; types: a1: userdata, a2: function
    local u5 = a1:Connect(function(a1) -- Line: 15; upvalues: a2 (val); types: a1: userdata
        a2(a1.UserId)
    end)
    return function() -- Line: 18; upvalues: u5 (val)
        u5:Disconnect()
    end
end

return Signals.createComputed(function()
    -- Line: 23
    -- upvalues: createInServerPlayersStore (val), getLocalUserId (val), Players (val), BlockingUtility (val)
    return createInServerPlayersStore({
        getLocalUserId = getLocalUserId,
        getPlayerUserIds = function() -- Line: 26; upvalues: Players (upval)
            local v1 = {}

            for i, j in Players:GetPlayers() do
                table.insert(v1, j.UserId)
            end

            return v1
        end,
        onPlayerAdded = function(a1) -- Line: 33; upvalues: Players (upval); types: a1: function
            local u6 = Players.PlayerAdded:Connect(function(a1_2)
                -- Line: 15
                -- upvalues: a1 (val)
                -- types: a1_2: userdata
                a1(a1_2.UserId)
            end)
            return function() -- Line: 18; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        onPlayerRemoving = function(a1) -- Line: 36; upvalues: Players (upval); types: a1: function
            local u6 = Players.PlayerRemoving:Connect(function(a1_2)
                -- Line: 15
                -- upvalues: a1 (val)
                -- types: a1_2: userdata
                a1(a1_2.UserId)
            end)
            return function() -- Line: 18; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        isBlocked = function(a1) -- Line: 39; upvalues: BlockingUtility (upval); types: a1: number
            return BlockingUtility:IsPlayerBlockedByUserId(a1)
        end,
        onBlockedStatusChanged = function(a1) -- Line: 42; upvalues: BlockingUtility (upval); types: a1: function
            local u8 = BlockingUtility:GetBlockedStatusChangedEvent():Connect(a1)
            return function() -- Line: 44; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
    })
end)