-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.RestyleTimer
-- Decompile time: 3.47 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Chrome = CoreGui:WaitForChild("RobloxGui").Modules.Chrome
local Stores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagTopBarRefactor = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarRefactor
local RestyleTimer = require(CorePackages.Workspace.Packages.InExperienceCloudPlay.RestyleTimer)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local useObservableValue = require(Chrome.ChromeShared.Hooks.useObservableValue)
local v1 = (require(CorePackages.Workspace.Packages.Chrome)).Enabled()
local GamepadConnector = if not SharedFlags.FFlagEnableConsoleExpControls then
    nil
else
    if not v1 then nil else require(script.Parent.Parent.GamepadConnector)
local u87 = if not SharedFlags.FFlagAddUILessMode then
    nil
else
    if SharedFlags.FIntAddUILessModeVariant == 0 then
        nil
    else
        if not Stores.GetUILessStore then nil else Stores.GetUILessStore(false)
local u95 = Signals.createComputed(function(a1) -- Line: 27; upvalues: u87 (val)
    local v1 = false

    if u87 ~= nil then
        v1 = u87.getUILessModeEnabled(a1) and not u87.getUIVisible(a1)
    end

    return v1
end)
local u109 = if GamepadConnector ~= nil then
    GamepadConnector:getShowTopBar()
else
    ChromeUtils.ObservableValue.new(true)

return function(a1)
    -- Line: 42
    -- upvalues: useObservableValue (val), u109 (val), SignalsReact (val), u95 (val), React (val), RestyleTimer (val)
    -- upvalues: FFlagTopBarRefactor (val)
    local v1
    local v2 = useObservableValue(a1.showTopBar or u109)
    local v3 = SignalsReact.useSignalState(u95)
    local createElement = React.createElement
    local v4 = {
        buttonSize = a1.buttonSize,
        layoutOrder = a1.layoutOrder,
        onAreaChanged = a1.onAreaChanged,
        onAreaRemoved = a1.onAreaRemoved,
    }

    if not FFlagTopBarRefactor then
        v1 = true

        if v2 ~= false then
            v1 = false

            if a1.followsUILessMode == true then
                v1 = v3
            end
        end
    else
        v1 = nil
    end

    v4.isHidden = v1
    v4.isTopBarVisible = if not FFlagTopBarRefactor then nil else v2 ~= false

    return createElement(RestyleTimer, v4)
end