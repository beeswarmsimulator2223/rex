-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.PlayerServiceConnector
-- Decompile time: 5.64 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local AddPlayer = require(Parent.Actions.AddPlayer)
local RemovePlayer = require(Parent.Actions.RemovePlayer)
local MakePlayerInfoRequests = require(Parent.Thunks.MakePlayerInfoRequests)
local EventConnection = require(script.Parent.EventConnection)
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagReplacePlayerIconRoduxWithSignal = require(CorePackages.Workspace.Packages.SharedFlags).FFlagReplacePlayerIconRoduxWithSignal
local u61 = game:DefineFastFlag("DeferPlayerInfoRequests", false)
local PlayerIconInfoStore = (require(CorePackages.Workspace.Packages.PlayerIconInfoStore)).PlayerIconInfoStore
local v1 = Roact.PureComponent:extend("PlayerServiceConnector")

function v1.didMount(a1)
    -- Line: 23
    -- upvalues: Players (val), FFlagBadgeVisibilitySettingEnabled (val), RobloxReplicatedStorage (val), u61 (val)
    for i, v in ipairs((Players:GetPlayers())) do
        a1.props.addPlayer(v)
        a1.props.makePlayerInfoRequests(v)
    end

    if FFlagBadgeVisibilitySettingEnabled then
        spawn(function()
            -- Line: 31
            -- upvalues: RobloxReplicatedStorage (upval), a1 (val), Players (upval), u61 (upval)
            local SendPlayerProfileSettings = RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", (1 / 0))
            a1.sendPlayerProfileSettingsConnection = SendPlayerProfileSettings.OnClientEvent:Connect(function(a1_2)
                -- Line: 33
                -- upvalues: Players (upval), u61 (upval), a1 (upval)
                -- types: a1_2: string
                local v1 = tonumber(a1_2)
                local PlayerByUserId = Players:GetPlayerByUserId(v1)

                if PlayerByUserId then
                    if u61 then
                        task.defer(function() -- Line: 38; upvalues: a1 (upval), PlayerByUserId (val)
                            a1.props.makePlayerInfoRequests(PlayerByUserId)
                        end)
                        return
                    end

                    a1.props.makePlayerInfoRequests(PlayerByUserId)
                end
            end)
        end)
    end
end

function v1.render(a1) -- Line: 50; upvalues: Roact (val), EventConnection (val), Players (val)
    return Roact.createFragment({
        PlayerAddedConnection = Roact.createElement(
            EventConnection,
            {
                event = Players.PlayerAdded,
                callback = function(a1_2) -- Line: 54; upvalues: a1 (val)
                    a1.props.addPlayer(a1_2)
                    a1.props.makePlayerInfoRequests(a1_2)
                end,
            }
        ),
        PlayerRemovingConnection = Roact.createElement(
            EventConnection,
            {
                event = Players.PlayerRemoving,
                callback = function(a1_2) -- Line: 62; upvalues: a1 (val)
                    a1.props.removePlayer(a1_2)
                end,
            }
        ),
    })
end

function v1.willUnmount(a1) -- Line: 69; upvalues: Players (val), FFlagBadgeVisibilitySettingEnabled (val)
    for i, v in ipairs((Players:GetPlayers())) do
        a1.props.removePlayer(v)
    end

    if FFlagBadgeVisibilitySettingEnabled and a1.sendPlayerProfileSettingsConnection then
        a1.sendPlayerProfileSettingsConnection:Disconnect()
    end
end

return RoactRodux.connect(
    nil,
    function(a1)
        -- Line: 80
        -- upvalues: AddPlayer (val), MakePlayerInfoRequests (val), FFlagReplacePlayerIconRoduxWithSignal (val)
        -- upvalues: PlayerIconInfoStore (val), RemovePlayer (val)
        return {
            addPlayer = function(a1_2) -- Line: 82; upvalues: a1 (val), AddPlayer (upval)
                return a1(AddPlayer(a1_2))
            end,
            makePlayerInfoRequests = function(a1_2) -- Line: 86; upvalues: a1 (val), MakePlayerInfoRequests (upval)
                return a1(MakePlayerInfoRequests(a1_2))
            end,
            removePlayer = function(a1_2)
                -- Line: 90
                -- upvalues: FFlagReplacePlayerIconRoduxWithSignal (upval), PlayerIconInfoStore (upval), a1 (val)
                -- upvalues: RemovePlayer (upval)
                if FFlagReplacePlayerIconRoduxWithSignal then
                    PlayerIconInfoStore.removePlayer(a1_2.UserId)
                end

                return a1(RemovePlayer(a1_2))
            end,
        }
    end
)(v1)