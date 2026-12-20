-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.utils.CardsHelper
-- Decompile time: 1.56 ms

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local RoactUtils = require(Parent.RoactUtils)
local FFlagEnableCallCard = require(SocialCards.Flags.FFlagEnableCallCard)
local FFlagEnableExperienceInviteCard = require(Parent.SharedFlags).FFlagEnableExperienceInviteCard
local createLazyComponent = RoactUtils.Components.createLazyComponent
local v1 = {
    scheduled_group_up = createLazyComponent(function() -- Line: 11; upvalues: SocialCards (val)
        return require(SocialCards.Components).ScheduledSquadCard
    end),
    group_up = createLazyComponent(function() -- Line: 14; upvalues: SocialCards (val)
        return require(SocialCards.Components).SquadCard.SquadCard
    end),
}

if FFlagEnableCallCard then
    v1.call = createLazyComponent(function() -- Line: 20; upvalues: SocialCards (val)
        return require(SocialCards.Components.CallCard)
    end)
end

if FFlagEnableExperienceInviteCard then
    v1.experience_invite = createLazyComponent(function() -- Line: 26; upvalues: SocialCards (val)
        return require(SocialCards.Components.ExperienceInviteCard)
    end)
end

return {CardComponent = v1}