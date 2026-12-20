-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.mountCreatorAgentResumeToastReceiver
-- Decompile time: 1.30 ms

local CoreGui = game:GetService("CoreGui")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local BuildEventReceiver = require(BuildExperience.BuildEventReceiver)

return function(a1)
    -- Line: 11
    -- upvalues: CoreGui (val), ReactRoblox (val), React (val), BuildEventReceiver (val)
    -- types: a1: boolean
    local Folder = Instance.new("Folder")
    Folder.Name = "BuildEventReceiver"
    Folder.Parent = CoreGui
    local v1 = ReactRoblox.createRoot(Folder)

    v1:render(
        (React.createElement(
            BuildEventReceiver,
            {isInExperience = true, isBuildModeActive = a1}
        ))
    )

    return v1
end