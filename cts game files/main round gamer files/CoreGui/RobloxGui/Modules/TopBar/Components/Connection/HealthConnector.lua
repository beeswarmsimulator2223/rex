-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.HealthConnector
-- Decompile time: 6.36 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent
local FFlagTopBarSignalizeHealthBar = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeHealthBar
local SetIsDead = require(Parent.Actions.SetIsDead)
local UpdateHealth = require(Parent.Actions.UpdateHealth)
local EventConnection = require(Parent.Parent.Common.EventConnection)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

local v1 = Roact.PureComponent:extend("HealthConnector")
v1.validateProps = t.strictInterface({setIsDead = t.callback, updateHealth = t.callback})

function v1.init(a1) -- Line: 34
    a1:setState({})
end

function v1.didMount(a1) -- Line: 41; upvalues: LocalPlayer (ref)
    local Character = LocalPlayer.Character
    local v1 = nil

    if Character then
        v1 = Character:FindFirstChildOfClass("Humanoid")
    end

    a1:setState({character = Character, humanoid = v1})
end

function v1.render(a1) -- Line: 54; upvalues: Roact (val), EventConnection (val), LocalPlayer (ref)
    local v1 = {}

    if a1.state.humanoid then
        v1.HealthChangedConnection = Roact.createElement(
            EventConnection,
            {
                event = a1.state.humanoid.HealthChanged,
                callback = function(a1_2) -- Line: 60; upvalues: a1 (val)
                    a1.props.updateHealth(a1.state.humanoid.Health, a1.state.humanoid.MaxHealth)
                end,
            }
        )
        v1.HumanoidDiedConnection = Roact.createElement(
            EventConnection,
            {
                event = a1.state.humanoid.Died,
                callback = function() -- Line: 67; upvalues: a1 (val)
                    a1.props.setIsDead(true)
                end,
            }
        )
    elseif a1.state.character then
        v1.ChildAddedConnection = Roact.createElement(
            EventConnection,
            {
                event = a1.state.character.ChildAdded,
                callback = function(a1_2) -- Line: 74; upvalues: a1 (val)
                    if a1_2:IsA("Humanoid") then
                        a1:setState({humanoid = a1_2})
                    end
                end,
            }
        )
    end

    v1.CharacterAddedConnection = Roact.createElement(
        EventConnection,
        {
            event = LocalPlayer.CharacterAdded,
            callback = function(a1_2) -- Line: 86; upvalues: a1 (val), Roact (upval)
                local v1 = {}
                local Humanoid = a1_2:FindFirstChildOfClass("Humanoid") or Roact.None
                v1.humanoid = Humanoid
                v1.character = a1_2

                a1:setState(v1)
                a1.props.setIsDead(false)
            end,
        }
    )
    v1.CharacterRemovingConnection = Roact.createElement(
        EventConnection,
        {
            event = LocalPlayer.CharacterRemoving,
            callback = function() -- Line: 97; upvalues: a1 (val), Roact (upval)
                a1:setState({humanoid = Roact.None, character = Roact.None})
            end,
        }
    )

    return Roact.createFragment(v1)
end

function v1.didUpdate(a1, a2, a3) -- Line: 108
    if a1.state.humanoid == nil then
        a1.props.updateHealth(0, 0)
    elseif a1.state.humanoid ~= a3.humanoid then
        a1.props.setIsDead(false)
        a1.props.updateHealth(a1.state.humanoid.Health, a1.state.humanoid.MaxHealth)
    end

    if a1.state.character and a1.state.character ~= a3.character then
        local Humanoid = a1.state.character:FindFirstChildWhichIsA("Humanoid")

        if Humanoid and Humanoid ~= a1.state.humanoid then
            a1:setState({humanoid = Humanoid})
        end
    end
end

return if not FFlagTopBarSignalizeHealthBar then
    RoactRodux.UNSTABLE_connect2(
        nil,
        function(a1) -- Line: 126; upvalues: SetIsDead (val), UpdateHealth (val)
            return {
                setIsDead = function(a1_2) -- Line: 128; upvalues: a1 (val), SetIsDead (upval)
                    return a1(SetIsDead(a1_2))
                end,
                updateHealth = function(a1_2, a2) -- Line: 132; upvalues: a1 (val), UpdateHealth (upval)
                    return a1(UpdateHealth(a1_2, a2))
                end,
            }
        end
    )(v1)
else
    nil