-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.CurrentAvatarPreview
-- Decompile time: 1.13 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local FFlagAvatarWorkshopPreviewCategoryFocus = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopPreviewCategoryFocus)
local CurrentAvatarPreviewView = require(script.Parent.CurrentAvatarPreviewView)
local useCurrentAvatarPreviewViewModel = require(script.Parent.useCurrentAvatarPreviewViewModel)

return function(a1)
    -- Line: 18
    -- upvalues: useCurrentAvatarPreviewViewModel (val), FFlagAvatarWorkshopPreviewCategoryFocus (val), React (val)
    -- upvalues: CurrentAvatarPreviewView (val)
    return React.createElement(CurrentAvatarPreviewView, (useCurrentAvatarPreviewViewModel(if not FFlagAvatarWorkshopPreviewCategoryFocus then nil else a1)))
end