-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Flags.FFlagPYMKViewProfileAfterAccept
-- Decompile time: 0.87 ms

local Parent = script.Parent.Parent.Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("PYMKViewProfileAfterAccept", false)
    and (SharedFlags.FFlagUserListCtaIntegrationEnabled or SharedFlags.FFlagFriendsPageViewBtnEnabled)