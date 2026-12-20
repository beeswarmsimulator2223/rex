-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.getCustomizedInvitePromptParams
-- Decompile time: 1.62 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local getCustomizedInvitePromptUserId = require(script.Parent.getCustomizedInvitePromptUserId)

require(GameInvite.gameInviteModalType)

local FFlagFixPromptGameInviteUIMissingDisplayName = (require(Parent.SharedFlags)).FFlagFixPromptGameInviteUIMissingDisplayName

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: getCustomizedInvitePromptUserId (val), FFlagFixPromptGameInviteUIMissingDisplayName (val)
    -- types: a1: userdata?, a3: function
    local v1 = getCustomizedInvitePromptUserId(a1)
    local v2, v3 = a3(a2, v1)

    if not v2 then
        return nil
    end

    local v4 = {trigger = a2}

    if FFlagFixPromptGameInviteUIMissingDisplayName and v1 then
        v4.inviteUserId = v1
    end

    if v3 and a1 then
        if a1.InviteMessageId ~= "" then
            v4.inviteMessageId = a1.InviteMessageId
        end

        if v1 then
            v4.inviteUserId = v1
        end

        if a1.PromptMessage ~= "" then
            v4.promptMessage = a1.PromptMessage
        end

        if a1.LaunchData ~= "" then
            v4.launchData = a1.LaunchData
        end
    end

    return v4
end