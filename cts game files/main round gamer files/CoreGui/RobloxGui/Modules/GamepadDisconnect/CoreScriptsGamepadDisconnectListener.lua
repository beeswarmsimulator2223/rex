-- Script path: game:GetService("CoreGui").RobloxGui.Modules.GamepadDisconnect.CoreScriptsGamepadDisconnectListener
-- Decompile time: 2.15 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local EventIngestService = game:GetService("EventIngestService")
local React = require(CorePackages.Packages.React)
local InputUi = require(CorePackages.Workspace.Packages.InputUi)
local GamepadDisconnectedModal = InputUi.Gamepad.GamepadDisconnectedModal
local useGamepadDisconnectOverlayEffect = InputUi.Gamepad.useGamepadDisconnectOverlayEffect
local InGameMenuConstants = require(CoreGui.RobloxGui.Modules.InGameMenuConstants)
local u42 = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest.new(EventIngestService)

return function()
    -- Line: 14
    -- upvalues: React (val), useGamepadDisconnectOverlayEffect (val), u42 (val), InGameMenuConstants (val)
    -- upvalues: GamepadDisconnectedModal (val)
    local v1, u4 = React.useState(false)
    local v2 = {u4}
    local v3 = React.useCallback(
        function() -- Line: 16; upvalues: u4 (val)
            u4(false)
        end,
        v2
    )
    local v4 = {u4}

    useGamepadDisconnectOverlayEffect(
        React.useCallback(
            function() -- Line: 19; upvalues: u4 (val)
                u4(true)
            end,
            v4
        ),
        v3,
        u42,
        "InExperience"
    )

    if v1 then
        return React.createElement(
            "ScreenGui",
            {
                IgnoreGuiInset = true,
                OnTopOfCoreBlur = true,
                DisplayOrder = InGameMenuConstants.DisplayOrder.HeadsetDisconnectedDialog,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            },
            {GamepadDisconnectedModal = React.createElement(GamepadDisconnectedModal)}
        )
    end

    return nil
end