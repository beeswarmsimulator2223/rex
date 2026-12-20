-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Contexts.useSocialCarouselContext
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local SocialCarouselContext = require(script.Parent.SocialCarouselContext)
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val), SocialCarouselContext (val)
    return React.useContext(SocialCarouselContext)
end