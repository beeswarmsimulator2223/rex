-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeSelectedOption
-- Decompile time: 0.43 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceTimedOptions")).Parent
local useWearTimeSelectedOptionViewModel = require(script.Parent.useWearTimeSelectedOptionViewModel)
local WearTimeSelectedOptionView = require(script.Parent.WearTimeSelectedOptionView)

require(Parent.AvatarExperienceCommon)

return function(a1)
    -- Line: 18
    -- upvalues: useWearTimeSelectedOptionViewModel (val), WearTimeSelectedOptionView (val)
    -- types: a1: table
    return WearTimeSelectedOptionView((useWearTimeSelectedOptionViewModel(a1)))
end