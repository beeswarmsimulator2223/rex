-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishConfigurationContent.PublishConfigurationContentContainer
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local PublishConfigurationContentView = require(script.Parent.PublishConfigurationContentView)
local usePublishConfigurationContentViewModel = require(script.Parent.usePublishConfigurationContentViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: usePublishConfigurationContentViewModel (val), React (val), PublishConfigurationContentView (val)
    return React.createElement(PublishConfigurationContentView, (usePublishConfigurationContentViewModel(a1)))
end