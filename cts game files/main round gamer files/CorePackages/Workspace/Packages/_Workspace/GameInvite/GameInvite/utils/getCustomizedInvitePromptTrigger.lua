-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.getCustomizedInvitePromptTrigger
-- Decompile time: 0.77 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstants = require(GameInvite.GameInviteConstants)

require(GameInvite.gameInviteModalType)

local getCustomizedInvitePromptUserId = require(script.Parent.getCustomizedInvitePromptUserId)

return function(a1)
    -- Line: 7
    -- upvalues: getCustomizedInvitePromptUserId (val), GameInviteConstants (val)
    -- types: a1: userdata?
    return getCustomizedInvitePromptUserId(a1) and GameInviteConstants.Triggers.DeveloperSingle
        or GameInviteConstants.Triggers.DeveloperMultiple
end