-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection
-- Decompile time: 2.28 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Parent = script.Parent.Parent
local FFlagTopBarDeprecateCoreGuiRodux = require(Parent.Flags.FFlagTopBarDeprecateCoreGuiRodux)
local FFlagTopBarDeprecateChatRodux = require(Parent.Flags.FFlagTopBarDeprecateChatRodux)
local FFlagTopBarDeprecateDisplayOptionsRodux = require(Parent.Flags.FFlagTopBarDeprecateDisplayOptionsRodux)
local FFlagTopBarDeprecateRespawnRodux = require(Parent.Flags.FFlagTopBarDeprecateRespawnRodux)
local FFlagTopBarDeprecateMoreMenuRodux = require(Parent.Flags.FFlagTopBarDeprecateMoreMenuRodux)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeHealthBar = CoreGuiCommon.Flags.FFlagTopBarSignalizeHealthBar
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local CoreGuiConnector = require(script.CoreGuiConnector)
local MenuConnector = require(script.MenuConnector)
local ChatConnector = require(script.ChatConnector)
local HealthConnector = require(script.HealthConnector)
local EnabledNotifier = require(script.EnabledNotifier)
local OpenUIConnector = require(script.OpenUIConnector)

require(script.LastInputTypeConnector)

local v1 = Roact.PureComponent:extend("Connection")

function v1.render(a1)
    -- Line: 26
    -- upvalues: Roact (val), FFlagTopBarDeprecateCoreGuiRodux (val), CoreGuiConnector (val)
    -- upvalues: FFlagTopBarSignalizeMenuOpen (val), FFlagTopBarDeprecateRespawnRodux (val), MenuConnector (val)
    -- upvalues: FFlagTopBarDeprecateChatRodux (val), ChatConnector (val), FFlagTopBarSignalizeHealthBar (val)
    -- upvalues: HealthConnector (val), FFlagTopBarDeprecateDisplayOptionsRodux (val), EnabledNotifier (val)
    -- upvalues: FFlagTopBarDeprecateMoreMenuRodux (val), OpenUIConnector (val)
    local createFragment = Roact.createFragment
    local v1 = {
        CoreGuiConnector = if not FFlagTopBarDeprecateCoreGuiRodux then Roact.createElement(CoreGuiConnector) else nil,
    }
    v1.MenuConnector = if not FFlagTopBarSignalizeMenuOpen then
        Roact.createElement(MenuConnector)
    else
        if not FFlagTopBarDeprecateRespawnRodux then Roact.createElement(MenuConnector) else nil
    v1.ChatConnector = if not FFlagTopBarDeprecateChatRodux then
        Roact.createElement(ChatConnector)
    else
        nil
    v1.HealthConnector = if not FFlagTopBarSignalizeHealthBar then
        Roact.createElement(HealthConnector)
    else
        nil
    v1.EnabledNotifier = if not FFlagTopBarDeprecateDisplayOptionsRodux then
        Roact.createElement(EnabledNotifier)
    else
        nil
    v1.OpenUIConnector = if not FFlagTopBarDeprecateMoreMenuRodux then
        Roact.createElement(OpenUIConnector)
    else
        nil

    return createFragment(v1)
end

return v1