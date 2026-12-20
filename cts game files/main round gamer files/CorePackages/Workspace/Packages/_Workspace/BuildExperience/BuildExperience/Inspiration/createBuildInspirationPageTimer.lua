-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.createBuildInspirationPageTimer
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local SduiSurfaceLoadTimeTracker = require(Parent.SduiSharedUtilities).SduiSurfaceLoadTimeTracker

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: SduiSurfaceLoadTimeTracker (val)
    -- types: a1: string, a2: string, a3: string
    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        a1,
        {eventName = a2, metadata = {page = a3}}
    )
    v1.start(a3)

    if a3 == "mount" then
        v1.logRenderStarted()
    end

    return v1
end