-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.leaveExperience
-- Decompile time: 0.57 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")

return function(a1) -- Line: 10; upvalues: GuiService (val), RunService (val); types: a1: function?
    GuiService.SelectedCoreObject = nil
    RunService.RenderStepped:Wait()
    RunService.RenderStepped:Wait()

    if a1 then
        a1()
    end

    game:Shutdown()
end