-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.BuildChatCarousel
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

require(script.Parent.BuildChatCarouselTypes)

local BuildChatCarouselView = require(script.Parent.BuildChatCarouselView)
local useBuildChatCarouselViewModel = require(script.Parent.useBuildChatCarouselViewModel)

return function(a1)
    -- Line: 12
    -- upvalues: useBuildChatCarouselViewModel (val), React (val), BuildChatCarouselView (val)
    return React.createElement(BuildChatCarouselView, (useBuildChatCarouselViewModel(a1)))
end