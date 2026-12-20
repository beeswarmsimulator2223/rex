-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection.FriendStatusConnector
-- Decompile time: 2.30 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local Parent = script.Parent.Parent.Parent
local SetFriendStatus = require(Parent.Actions.SetFriendStatus)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local v1 = Roact.PureComponent:extend("FriendStatusConnector")

function v1.init(a1) -- Line: 15; upvalues: Players (val)
    a1.state = {localPlayer = Players.LocalPlayer}
end

function v1.render(a1) -- Line: 21; upvalues: Roact (val), ExternalEventConnection (val), Players (val)
    local v1 = {
        PlayerAdded = Roact.createElement(
            ExternalEventConnection,
            {
                event = Players.PlayerAdded,
                callback = function(a1_2) -- Line: 25; upvalues: Players (upval), a1 (val)
                    if a1_2 == Players.LocalPlayer then
                        a1:setState({localPlayer = a1_2})
                        return
                    end

                    a1.props.setFriendStatus(a1_2.UserId, Enum.FriendStatus.Unknown)
                end,
            }
        ),
        PlayerRemoving = Roact.createElement(
            ExternalEventConnection,
            {
                event = Players.PlayerRemoving,
                callback = function(a1_2) -- Line: 38; upvalues: a1 (val)
                    a1.props.setFriendStatus(a1_2.UserId, nil)
                end,
            }
        ),
    }

    if a1.state.localPlayer then
        v1.FriendStatusChanged = Roact.createElement(
            ExternalEventConnection,
            {
                event = Players.LocalPlayer.FriendStatusChanged,
                callback = function(a1_2, a2) -- Line: 47; upvalues: a1 (val)
                    a1.props.setFriendStatus(a1_2.UserId, a2)
                end,
            }
        )
    end

    return Roact.createFragment(v1)
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1) -- Line: 56; upvalues: SetFriendStatus (val)
        return {
            setFriendStatus = function(a1_2, a2) -- Line: 58; upvalues: a1 (val), SetFriendStatus (upval)
                return a1(SetFriendStatus(a1_2, a2))
            end,
        }
    end
)(v1)