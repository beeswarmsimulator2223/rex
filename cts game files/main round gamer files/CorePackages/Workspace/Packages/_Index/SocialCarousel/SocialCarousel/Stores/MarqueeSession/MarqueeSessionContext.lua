-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Stores.MarqueeSession.MarqueeSessionContext
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local React = require(Parent.React)

require(script.Parent.createMarqueeSessionStore)

return {MarqueeSessionContext = React.createContext(nil)}