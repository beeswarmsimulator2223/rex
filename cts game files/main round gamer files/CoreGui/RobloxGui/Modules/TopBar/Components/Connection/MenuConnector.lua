-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.MenuConnector
-- Decompile time: 4.44 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui_2 = CoreGui:WaitForChild("RobloxGui")
local PerfUtils = require(RobloxGui_2.Modules.Common.PerfUtils)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SetRespawnBehaviour = require(Parent.Actions.SetRespawnBehaviour)
local EventConnection = require(Parent.Parent.Common.EventConnection)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local GetFFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)
local FFlagTopBarSignalizeMenuOpen = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarDeprecateRespawnRodux = require(Parent.Flags.FFlagTopBarDeprecateRespawnRodux)
local v1 = Roact.PureComponent:extend("MenuConnector")
v1.validateProps = t.strictInterface({
    setMenuOpen = if not FFlagTopBarSignalizeMenuOpen then t.callback else nil,
    setRespawnBehaviour = t.callback,
})

function v1.didMount(a1)
    -- Line: 38
    -- upvalues: isNewInGameMenuEnabled (val), RobloxGui (val), FFlagTopBarSignalizeMenuOpen (val)
    if isNewInGameMenuEnabled() then
        local InGameMenuInit = require(RobloxGui.Modules.InGameMenuInit)

        if not FFlagTopBarSignalizeMenuOpen then
            a1.props.setMenuOpen(InGameMenuInit.getOpen())
        end

        local v1, v2 = InGameMenuInit.getRespawnBehaviour()
        a1.props.setRespawnBehaviour(v1, v2)

        return
    end

    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

    if not FFlagTopBarSignalizeMenuOpen then
        a1.props.setMenuOpen(SettingsHub:GetVisibility())
    end

    local RespawnBehaviour, RespawnBehaviour_2 = SettingsHub:GetRespawnBehaviour()
    a1.props.setRespawnBehaviour(RespawnBehaviour, RespawnBehaviour_2)
end

function v1.render(a1)
    -- Line: 58
    -- upvalues: isNewInGameMenuEnabled (val), RobloxGui (val), Roact (val), FFlagTopBarSignalizeMenuOpen (val)
    -- upvalues: EventConnection (val), GetFFlagEnableInGameMenuDurationLogger (val), PerfUtils (val)
    if isNewInGameMenuEnabled() then
        local InGameMenuInit = require(RobloxGui.Modules.InGameMenuInit)
        return Roact.createFragment({
            MenuOpenChangedConnection = if not FFlagTopBarSignalizeMenuOpen then
                Roact.createElement(
                    EventConnection,
                    {
                        event = (InGameMenuInit.getOpenChangedEvent()).Event,
                        callback = function(a1_2) -- Line: 70; upvalues: a1 (val)
                            a1.props.setMenuOpen(a1_2)
                        end,
                    }
                )
            else
                nil,
            RespawnBehaviourConnection = Roact.createElement(
                EventConnection,
                {
                    event = (InGameMenuInit.getRespawnBehaviourChangedEvent()).Event,
                    callback = function(a1_2, a2) -- Line: 77; upvalues: a1 (val)
                        a1.props.setRespawnBehaviour(a1_2, a2)
                    end,
                }
            ),
        })
    end

    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

    return Roact.createFragment({
        MenuOpenChangedConnection = if not FFlagTopBarSignalizeMenuOpen then
            Roact.createElement(
                EventConnection,
                {
                    event = SettingsHub.SettingsShowEvent.Event,
                    callback = function(a1_2)
                        -- Line: 91
                        -- upvalues: GetFFlagEnableInGameMenuDurationLogger (upval), PerfUtils (upval), a1 (val)
                        if GetFFlagEnableInGameMenuDurationLogger() and a1_2 then
                            PerfUtils.menuOpenBegin()
                        end

                        a1.props.setMenuOpen(a1_2)
                    end,
                }
            )
        else
            nil,
        RespawnBehaviourConnection = Roact.createElement(
            EventConnection,
            {
                event = SettingsHub.RespawnBehaviourChangedEvent.Event,
                callback = function(a1_2, a2) -- Line: 101; upvalues: a1 (val)
                    a1.props.setRespawnBehaviour(a1_2, a2)
                end,
            }
        ),
    })
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1)
        -- Line: 109
        -- upvalues: FFlagTopBarSignalizeMenuOpen (val), SetMenuOpen (val), FFlagTopBarDeprecateRespawnRodux (val)
        -- upvalues: SetRespawnBehaviour (val)
        return {
            setMenuOpen = if not FFlagTopBarSignalizeMenuOpen then
                function(a1_2) -- Line: 111; upvalues: a1 (val), SetMenuOpen (upval)
                    return a1(SetMenuOpen(a1_2))
                end
            else
                nil,
            setRespawnBehaviour = not FFlagTopBarDeprecateRespawnRodux
                and function(a1_2, a2) -- Line: 115; upvalues: a1 (val), SetRespawnBehaviour (upval)
                    return a1(SetRespawnBehaviour(a1_2, a2))
                end
                or nil,
        }
    end
)(v1)