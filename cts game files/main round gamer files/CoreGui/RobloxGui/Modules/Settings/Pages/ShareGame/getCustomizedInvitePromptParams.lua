-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.getCustomizedInvitePromptParams
-- Decompile time: 1.29 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Modules = CoreGui.RobloxGui.Modules
local Constants = require(Modules.Settings.Pages.ShareGame.Constants)
local FFlagFixPromptGameInviteUIMissingDisplayName = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagFixPromptGameInviteUIMissingDisplayName

return function(a1, a2)
    -- Line: 12
    -- upvalues: Constants (val), FFlagFixPromptGameInviteUIMissingDisplayName (val)
    -- types: a1: userdata?, a2: function
    local InviteUser
    local v1, v2 = a2(if not (if not a1 then nil else if a1.InviteUser == 0 then nil else a1.InviteUser) then Constants.Triggers.DeveloperMultiple else Constants.Triggers.DeveloperSingle, InviteUser)

    if not v1 then
        return nil
    end

    local v3 = {}

    if FFlagFixPromptGameInviteUIMissingDisplayName and InviteUser then
        v3.inviteUserId = InviteUser
    end

    if v2 and a1 then
        if a1.InviteMessageId ~= "" then
            v3.inviteMessageId = a1.InviteMessageId
        end

        if a1.InviteUser ~= 0 then
            v3.inviteUserId = a1.InviteUser
        end

        if a1.PromptMessage ~= "" then
            v3.promptMessage = a1.PromptMessage
        end

        if a1.LaunchData ~= "" then
            v3.launchData = a1.LaunchData
        end
    end

    return v3
end