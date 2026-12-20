-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPromptSubtitle
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local React = require(Parent.React)

require(Parent.DataHydration)

local VerifiedBadges = require(Parent.VerifiedBadges)
local Text = (require(Parent.Foundation)).Text

return function(a1) -- Line: 16; upvalues: React (val), VerifiedBadges (val), Text (val); types: a1: table
    if a1.creator.hasVerifiedBadge then
        return React.createElement(
            VerifiedBadges.EmojiWrapper,
            {emoji = VerifiedBadges.emoji.verified, layoutOrder = a1.layoutOrder},
            {
                CreatorName = React.createElement(
                    Text,
                    {
                        tag = "text-body-large content-default auto-xy text-truncate-split padding-right-xxsmall",
                        Text = a1.creator.name,
                    }
                ),
            }
        )
    end

    return React.createElement(
        Text,
        {
            tag = "text-body-large content-default auto-xy text-truncate-split padding-right-xxsmall",
            Text = a1.creator.name,
            LayoutOrder = a1.layoutOrder,
        }
    )
end