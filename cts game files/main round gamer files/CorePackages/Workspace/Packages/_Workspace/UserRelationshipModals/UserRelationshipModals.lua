-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals
-- Decompile time: 2.18 ms

local PromptFriendRequestModalContainer = require(script.Components.PromptFriendRequestModalContainer)
local launchUserRelationshipModal = require(script.InExperience.launchUserRelationshipModal)

return {
    ["jest.config"] = script["jest.config"],
    launchPromptFriendRequestModal = function(a1)
        -- Line: 6
        -- upvalues: launchUserRelationshipModal (val), PromptFriendRequestModalContainer (val)
        -- types: a1: number
        launchUserRelationshipModal(
            PromptFriendRequestModalContainer,
            {userId = a1}
        )
    end,
}