-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.SaveButton.SaveButtonContainer
-- Decompile time: 0.65 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useSaveButtonProps = require(AvatarExperienceSave.SaveButton.useSaveButtonProps)
local SaveButton = require(AvatarExperienceSave.SaveButton.SaveButton)

return function(a1) -- Line: 10; upvalues: React (val), SaveButton (val), Dash (val), useSaveButtonProps (val)
    return React.createElement(SaveButton, Dash.assign(a1, useSaveButtonProps()))
end