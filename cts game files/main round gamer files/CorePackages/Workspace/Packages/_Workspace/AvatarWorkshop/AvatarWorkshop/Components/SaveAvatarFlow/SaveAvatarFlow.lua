-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SaveAvatarFlow.SaveAvatarFlow
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local SaveAvatarFlowView = require(script.Parent.SaveAvatarFlowView)
local useSaveAvatarFlowViewModel = require(script.Parent.useSaveAvatarFlowViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: useSaveAvatarFlowViewModel (val), React (val), SaveAvatarFlowView (val)
    -- types: a1: table
    return React.createElement(SaveAvatarFlowView, (useSaveAvatarFlowViewModel()))
end