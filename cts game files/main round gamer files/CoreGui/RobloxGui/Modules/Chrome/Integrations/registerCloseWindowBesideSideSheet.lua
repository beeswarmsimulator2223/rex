-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.registerCloseWindowBesideSideSheet
-- Decompile time: 1.82 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local GameInviteModalManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local Service = require(Chrome.Service)

return function()
    -- Line: 14
    -- upvalues: InExperienceSideSheet (val), IntegrationIds (val), GameInviteModalManager (val)
    -- upvalues: InExperienceAppChatModal (val), Service (val)
    InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(function()
        -- Line: 15
        -- upvalues: InExperienceSideSheet (upval), IntegrationIds (upval), GameInviteModalManager (upval)
        -- upvalues: InExperienceAppChatModal (upval), Service (upval)
        local v1 = InExperienceSideSheet.getWindowShownBesideSideSheet(false)

        if v1 == nil then
            return
        end

        InExperienceSideSheet.setWindowShownBesideSideSheet(nil)

        if v1 == IntegrationIds.InviteFriends then
            GameInviteModalManager:closeModal()
            return
        end

        if v1 == IntegrationIds.ConnectDropdown then
            if InExperienceAppChatModal:getVisible() then
                InExperienceAppChatModal.default:setVisible(false)
            end

            return
        end

        if Service:integrations()[v1] ~= nil and Service:isWindowOpen(v1) then
            Service:toggleWindow(v1)
        end
    end)
end