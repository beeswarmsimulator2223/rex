-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Hooks.useInitializeSplitPaneTelemetrySession
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local SplitPaneTelemetry = require(script.Parent.Parent.Telemetry.SplitPaneTelemetry)
local getTelemetrySnapshot = require(script.Parent.Parent.Telemetry.getTelemetrySnapshot)

return function(a1)
    -- Line: 9
    -- upvalues: React (val), SplitPaneStore (val), Signals (val), getTelemetrySnapshot (val), SplitPaneTelemetry (val)
    -- types: a1: boolean
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 10
            -- upvalues: a1 (val), SplitPaneStore (upval), Signals (upval), getTelemetrySnapshot (upval)
            -- upvalues: SplitPaneTelemetry (upval)
            if not a1 then
                return nil
            end

            local u4 = SplitPaneStore.getStore()

            return Signals.createEffect(function(a1)
                -- Line: 15
                -- upvalues: u4 (val), getTelemetrySnapshot (upval), SplitPaneTelemetry (upval)
                if u4.getIsTelemetrySessionInitialized(a1) then
                    return
                end

                local v1 = getTelemetrySnapshot(u4, a1)

                if SplitPaneTelemetry.logAppLaunchViewport(v1) then
                    u4.setIsTelemetrySessionInitialized(true)
                    SplitPaneTelemetry.logSplitPaneViewChange(v1, SplitPaneTelemetry.Action.Launch)
                    SplitPaneTelemetry.logStateChanged(SplitPaneTelemetry.getTelemetryStateFromMode(u4.getSupportPaneModeIfActive(false)), SplitPaneTelemetry.Action.Launch)
                end
            end)
        end,
        v1
    )
end