-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Emotes.EmotesPageContainer
-- Decompile time: 1.30 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)

require(AvatarWorkshop.Constants.InventoryPagesData)

local useNavigation = require(AvatarWorkshop.Hooks.useNavigation)
require(script.Parent.EmotesPageTypes)

local EmotesPageView = require(script.Parent.EmotesPageView)
local useEmotesPageViewModel = require(script.Parent.useEmotesPageViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: useNavigation (val), useEmotesPageViewModel (val), React (val), EmotesPageView (val)
    return React.createElement(
        EmotesPageView,
        (useEmotesPageViewModel({pageData = useNavigation().getParam("pageData")}))
    )
end