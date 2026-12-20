-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.isSubjectTo10ftPolicies
-- Decompile time: 0.50 ms

local u5 = game:DefineFastFlag("FriendCarouselHas10ftPolicies", false)
local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local isTenFootInterface = (require(FriendsCarousel.Parent.AppCommonLib)).isTenFootInterface

return function() -- Line: 5; upvalues: u5 (val), isTenFootInterface (val)
    if u5 then
        return isTenFootInterface()
    end

    return false
end