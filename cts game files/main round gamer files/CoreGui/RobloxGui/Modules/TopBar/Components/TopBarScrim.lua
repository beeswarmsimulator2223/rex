-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.TopBarScrim
-- Decompile time: 1.98 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local GamepadConnector = require(script.Parent.GamepadConnector)
local Scrim = CoreScriptsRoactCommon.Scrim
local FFlagEnableUISelector = CoreGuiCommon.Flags.FFlagEnableUISelector
local GetUiSelectorSignalStore = if not FFlagEnableUISelector then
    nil
else
    CoreGuiCommon.Stores.GetUiSelectorSignalStore

local function createComputedScrimVisible()
    -- Line: 19
    -- upvalues: Signals (val), GamepadConnector (val), ExpChat (val), FFlagEnableUISelector (val)
    -- upvalues: GetUiSelectorSignalStore (val)
    return Signals.createComputed(function(a1)
        -- Line: 20
        -- upvalues: GamepadConnector (upval), ExpChat (upval), FFlagEnableUISelector (upval)
        -- upvalues: GetUiSelectorSignalStore (upval)
        local v1 = GamepadConnector:topBarFocused(a1)
        local v2 = ExpChat.Stores.GetFocusNavigationStore(a1).getChatInputBarFocused(a1)
        local v3 = FFlagEnableUISelector and GetUiSelectorSignalStore(a1).getVisibility(a1)

        return v1 or v2 or v3
    end)
end

return React.memo(function()
    -- Line: 29
    -- upvalues: SignalsReact (val), createComputedScrimVisible (val), React (val), Scrim (val)
    return React.createElement(
        Scrim,
        {Visible = SignalsReact.useSignalBinding(createComputedScrimVisible())}
    )
end)