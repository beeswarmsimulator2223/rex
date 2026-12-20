-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Actions.SetLaunchContext
-- Decompile time: 0.97 ms

local AppStartup = script:FindFirstAncestor("AppStartup")
local Parent = AppStartup.Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(AppStartup.Enums)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {launchContext = a1}
    end
)