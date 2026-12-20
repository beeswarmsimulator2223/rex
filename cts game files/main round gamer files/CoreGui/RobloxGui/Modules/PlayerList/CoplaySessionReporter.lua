-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.CoplaySessionReporter
-- Decompile time: 6.37 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local t = require(CorePackages.Packages.t)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus
local u20 = {}
u20.mid = MessageBus.getMessageId("CoplaySession", "statusChanged")
u20.validateParams = t.strictInterface({universeId = t.string, isCoplaySession = t.boolean})

local function createCoplaySessionReporter(a1) -- Line: 32; types: a1: table
    local u1 = {}
    local u2 = false
    local u3 = false

    local function publish(a1_2) -- Line: 45; upvalues: a1 (val); types: a1_2: boolean
        a1.publish({universeId = a1.getUniverseId(), isCoplaySession = a1_2})
    end

    local function reportFriendStatus(a1_2, a2)
        -- Line: 52
        -- upvalues: a1 (val), u2 (ref), u3 (ref), u1 (val)
        -- types: a1_2: userdata
        local LocalPlayer = a1.players.LocalPlayer

        if u2
            and LocalPlayer
            and LocalPlayer.Parent == a1.players
            and a1_2 ~= LocalPlayer
            and a1_2.Parent == a1.players
            and a2 == Enum.FriendStatus.Friend then
            u3 = true
            u2 = false

            for i, j in u1 do
                j:Disconnect()
            end

            table.clear(u1)
            a1.publish({isCoplaySession = true, universeId = a1.getUniverseId()})
        end
    end

    local function lookUpFriendStatus(a1_2, a2)
        -- Line: 68
        -- upvalues: a1 (val), u2 (ref), u3 (ref), u1 (val)
        -- types: a1_2: userdata, a2: userdata
        local success, err = pcall(a1_2.GetFriendStatus, a1_2, a2)

        if success then
            local LocalPlayer = a1.players.LocalPlayer

            if u2
                and LocalPlayer
                and LocalPlayer.Parent == a1.players
                and a2 ~= LocalPlayer
                and a2.Parent == a1.players
                and err == Enum.FriendStatus.Friend then
                u3 = true
                u2 = false

                for i, j in u1 do
                    j:Disconnect()
                end

                table.clear(u1)
                a1.publish({isCoplaySession = true, universeId = a1.getUniverseId()})
            end
        end
    end

    local function checkPlayer(a1_2)
        -- Line: 75
        -- upvalues: a1 (val), u2 (ref), lookUpFriendStatus (val)
        -- types: a1_2: userdata
        local LocalPlayer = a1.players.LocalPlayer

        if u2
            and LocalPlayer
            and LocalPlayer.Parent == a1.players
            and a1_2 ~= LocalPlayer
            and a1_2.Parent == a1.players then
            task.spawn(lookUpFriendStatus, LocalPlayer, a1_2)
        end
    end

    return {
        start = function()
            -- Line: 89
            -- upvalues: a1 (val), u2 (ref), u3 (ref), u1 (val), reportFriendStatus (val), checkPlayer (val)
            -- upvalues: lookUpFriendStatus (val)
            local LocalPlayer = a1.players.LocalPlayer

            if not u2 and not u3 and LocalPlayer then
                local LocalPlayer_2
                u2 = true

                a1.publish({isCoplaySession = false, universeId = a1.getUniverseId()})
                table.insert(u1, (LocalPlayer.FriendStatusChanged:Connect(reportFriendStatus)))
                table.insert(u1, (a1.players.PlayerAdded:Connect(checkPlayer)))

                for i, j in a1.players:GetPlayers() do
                    LocalPlayer_2 = a1.players.LocalPlayer

                    if u2
                        and LocalPlayer_2
                        and LocalPlayer_2.Parent == a1.players
                        and j ~= LocalPlayer_2
                        and j.Parent == a1.players then
                        task.spawn(lookUpFriendStatus, LocalPlayer_2, j)
                    end
                end
            end
        end,
        stop = function() -- Line: 37; upvalues: u2 (ref), u1 (val)
            u2 = false

            for i, j in u1 do
                j:Disconnect()
            end

            table.clear(u1)
        end,
    }
end

local u31 = nil

return {
    new = createCoplaySessionReporter,
    getDefault = function()
        -- Line: 111
        -- upvalues: u31 (ref), createCoplaySessionReporter (val), Players (val), MessageBus (val), u20 (val)
        if u31 == nil then
            u31 = createCoplaySessionReporter({
                players = Players,
                getUniverseId = function() -- Line: 115
                    return (tostring(game.GameId))
                end,
                publish = function(a1) -- Line: 118; upvalues: MessageBus (upval), u20 (upval)
                    MessageBus.publish(u20, a1)
                end,
            })
        end

        return u31
    end,
    MessageDescriptor = u20,
}