-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Components.RestyleTimer.RestyleTimerContainer
-- Decompile time: 1.31 ms

local Parent = (script:FindFirstAncestor("InExperienceCloudPlay")).Parent
local React = require(Parent.React)
local RestyleTimerView = require(script.Parent.RestyleTimerView)
local useRestyleTimerViewModel = require(script.Parent.useRestyleTimerViewModel)

return function(a1) -- Line: 10; upvalues: useRestyleTimerViewModel (val), React (val), RestyleTimerView (val)
    local v1 = useRestyleTimerViewModel(a1)

    if v1 then
        return (React.createElement(RestyleTimerView, v1))
    end

    return nil
end