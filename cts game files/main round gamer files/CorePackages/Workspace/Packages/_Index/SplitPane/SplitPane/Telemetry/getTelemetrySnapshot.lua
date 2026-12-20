-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Telemetry.getTelemetrySnapshot
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Display = require(Parent.Display)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local SplitPaneTelemetry = require(script.Parent.SplitPaneTelemetry)

return function(a1, a2)
    -- Line: 14
    -- upvalues: Display (val), SplitPaneTelemetry (val), LocalUserIdStore (val)
    -- types: a1: table
    local v1 = Display.GetDisplayStore(a2)
    local v2 = v1.getViewportSize(a2)
    local v3 = v1.getPlatformScale(a2)
    local v4 = v1.getDesignSpaceViewportWidth(a2)
    local v5 = a1.getCurrentScreenOrientation(a2)
    local v6 = true

    if v5 ~= Enum.ScreenOrientation.LandscapeLeft then
        v6 = v5 == Enum.ScreenOrientation.LandscapeRight
    end

    local v7 = nil

    if v2 ~= Vector2.new(1, 1) and v5 ~= nil then
        v7 = Vector2.new(math.round(v4), (math.round(v2.Y / v3)))
    end

    local v8 = {viewportSize = v7, isLandscape = v6}
    local Hidden = if not a1.getIsSplitPaneCollapsedOrNotActive(a2) then
        SplitPaneTelemetry.View.Shown
    else
        SplitPaneTelemetry.View.Hidden
    v8.view = Hidden
    v8.userId = LocalUserIdStore.getCurrentUserId(a2)

    return v8
end