-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAssistantBuildStore.createAssistantBuildStore
-- Decompile time: 2.50 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceInGameShell = require(Parent.SharedFlags).FFlagBuildExperienceInGameShell
local Display = if not FFlagBuildExperienceInGameShell then require(Parent.Display) else nil
local Signals = require(Parent.Signals)
local FFlagBuildExperienceInExperienceEntryTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceInExperienceEntryTelemetry)
local getInExperienceEventIds = require(BuildExperience.Telemetry.getInExperienceEventIds)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function()
    -- Line: 22
    -- upvalues: FFlagBuildExperienceInGameShell (val), Signals (val), Display (val)
    -- upvalues: FFlagBuildExperienceInExperienceEntryTelemetry (val), sendBuildExperienceEvent (val)
    -- upvalues: getInExperienceEventIds (val)
    local u11 = if not FFlagBuildExperienceInGameShell then
        Signals.createComputed(function(a1) -- Line: 27; upvalues: Display (upval)
            local v1 = Display.GetDisplayStore(a1)
            local v2 = v1.getDisplaySize(a1)
            local v3 = v1.getViewportSize(a1)
            local v4 = false

            if v2 == Enum.DisplaySize.Small then
                v4 = v3.Y < v3.X
            end

            return v4
        end)
    else
        Signals.createSignal(false)
    local u15, u16 = Signals.createSignal(false)
    local u20, u21 = Signals.createSignal(true)

    return {
        getIsDisabled = u11,
        getIsDisabledTooltipOpen = u15,
        getIsOverlayVisible = u20,
        activate = function()
            -- Line: 38
            -- upvalues: u11 (ref), u16 (val), u15 (val), u21 (val), u20 (val)
            -- upvalues: FFlagBuildExperienceInExperienceEntryTelemetry (upval), sendBuildExperienceEvent (upval)
            -- upvalues: getInExperienceEventIds (upval)
            if u11(false) then
                u16(not u15(false))
                return
            end

            u16(false)
            u21(not u20(false))

            if FFlagBuildExperienceInExperienceEntryTelemetry then
                sendBuildExperienceEvent(
                    "BUILD_OVERLAY_TOGGLE_CLICK",
                    getInExperienceEventIds(),
                    {state = if not u20(false) then "close" else "open"}
                )
            end
        end,
        setIsDisabledTooltipOpen = u16,
        setIsOverlayVisible = u21,
    }
end