-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.CoreGuiConnector
-- Decompile time: 2.56 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local BlockedStatusChangedEvent = require(CorePackages.Workspace.Packages.BlockingUtility):GetBlockedStatusChangedEvent()
local Parent = script.Parent.Parent.Parent
local SetPerformanceStatsVisible = require(Parent.Actions.SetPerformanceStatsVisible)
local SetPlayerIsBlocked = require(Parent.Actions.SetPlayerIsBlocked)
local EventConnection = require(script.Parent.EventConnection)
local v1 = Roact.PureComponent:extend("CoreGuiConnector")

function v1.didMount(a1) -- Line: 22; upvalues: UserGameSettings (val)
    a1.props.setPerformanceStatsVisible(UserGameSettings.PerformanceStatsVisible)
end

function v1.render(a1)
    -- Line: 26
    -- upvalues: Roact (val), EventConnection (val), UserGameSettings (val), BlockedStatusChangedEvent (val)
    -- upvalues: Players (val)
    return Roact.createFragment({
        PerformanceStatsChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = UserGameSettings.PerformanceStatsVisibleChanged,
                callback = function(a1_2) -- Line: 30; upvalues: a1 (val)
                    a1.props.setPerformanceStatsVisible(a1_2)
                end,
            }
        ),
        BlockedStatusChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = BlockedStatusChangedEvent,
                callback = function(a1_2, a2) -- Line: 37; upvalues: Players (upval), a1 (val)
                    local PlayerByUserId = Players:GetPlayerByUserId(a1_2)

                    if PlayerByUserId then
                        a1.props.setPlayerIsBlocked(PlayerByUserId, a2)
                    end
                end,
            }
        ),
    })
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 47; upvalues: SetPerformanceStatsVisible (val), SetPlayerIsBlocked (val)
        return {
            setPerformanceStatsVisible = function(a1_2) -- Line: 49; upvalues: a1 (val), SetPerformanceStatsVisible (upval)
                return a1(SetPerformanceStatsVisible(a1_2))
            end,
            setPlayerIsBlocked = function(a1_2, a2) -- Line: 53; upvalues: a1 (val), SetPlayerIsBlocked (upval)
                return a1(SetPlayerIsBlocked(a1_2, a2))
            end,
        }
    end
)(v1)