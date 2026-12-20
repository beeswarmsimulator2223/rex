-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.SocialConnector
-- Decompile time: 1.45 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local SetPlayerFriendStatus = require(Parent.Actions.SetPlayerFriendStatus)
local EventConnection = require(script.Parent.EventConnection)
local v1 = Roact.PureComponent:extend("SocialConnector")

function v1.didMount(a1) -- Line: 17
    a1.mounted = true
end

function v1.render(a1) -- Line: 21; upvalues: Roact (val), EventConnection (val), Players (val)
    return Roact.createFragment({
        FriendStatusChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = Players.LocalPlayer.FriendStatusChanged,
                callback = function(a1_2, a2) -- Line: 25; upvalues: a1 (val)
                    a1.props.setPlayerFriendStatus(a1_2, a2)
                end,
            }
        ),
    })
end

function v1.willUnmount(a1) -- Line: 32
    a1.mounted = false
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 36; upvalues: SetPlayerFriendStatus (val)
        return {
            setPlayerFriendStatus = function(a1_2, a2) -- Line: 38; upvalues: a1 (val), SetPlayerFriendStatus (upval)
                return a1(SetPlayerFriendStatus(a1_2, a2))
            end,
        }
    end
)(v1)