-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceTimedOptions.AvatarExperienceTimedOptions.Components.WearTimeSelectedOptionInList
-- Decompile time: 1.22 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceTimedOptions")).Parent
local useWearTimeSelectedOptionViewModel = require(script.Parent.useWearTimeSelectedOptionViewModel)
local WearTimeSelectedOptionInListView = require(script.Parent.WearTimeSelectedOptionInListView)

require(Parent.AvatarExperienceCommon)

return function(a1)
    -- Line: 18
    -- upvalues: useWearTimeSelectedOptionViewModel (val), WearTimeSelectedOptionInListView (val)
    -- types: a1: table
    return WearTimeSelectedOptionInListView((useWearTimeSelectedOptionViewModel(a1)))
end