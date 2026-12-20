-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.InExperienceGameJoinCard.InExperienceGameJoinCard
-- Decompile time: 0.70 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local MobileGameJoinCard = require(GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard)
local useInExperienceGameJoinCardViewModel = require(script.Parent.useInExperienceGameJoinCardViewModel)

require(script.Parent.Types)

return function(a1)
    -- Line: 12
    -- upvalues: useInExperienceGameJoinCardViewModel (val), React (val), MobileGameJoinCard (val)
    return React.createElement(MobileGameJoinCard, (useInExperienceGameJoinCardViewModel(a1)))
end