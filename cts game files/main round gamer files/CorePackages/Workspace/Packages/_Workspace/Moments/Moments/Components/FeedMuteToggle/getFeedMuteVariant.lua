-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.getFeedMuteVariant
-- Decompile time: 0.86 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagEnableArgus = require(Parent.SharedFlags).FFlagEnableArgus
local FStringMomentsFeedMuteVariant = require(Moments.Flags.FStringMomentsFeedMuteVariant)
local u14 = {PlayButton = "PlayButton", UnderMore = "UnderMore"}

return function() -- Line: 15; upvalues: FFlagEnableArgus (val), u14 (val), FStringMomentsFeedMuteVariant (val)
    if not FFlagEnableArgus then
        return nil
    end

    return u14[FStringMomentsFeedMuteVariant]
end