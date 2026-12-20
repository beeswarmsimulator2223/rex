-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.GameInviteModalManager
-- Decompile time: 11.92 ms

local Players = game:GetService("Players")
local SocialService = game:GetService("SocialService")
local ContextActionService = game:GetService("ContextActionService")
local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local utils = GameInvite.utils

require(GameInvite.gameInviteModalType)

local Cryo = require(Parent.Cryo)
local GameInviteAnalyticsManager = require(GameInvite.analytics.GameInviteAnalyticsManager)
local getCustomizedInvitePromptParams = require(utils.getCustomizedInvitePromptParams)
local getCanSendAndCanCustomizeInvites = require(utils.getCanSendAndCanCustomizeInvites)
local isTriggerDDI = require(utils.gameInviteModalHelper).isTriggerDDI
local isTriggerGameMenu = require(utils.gameInviteModalHelper).isTriggerGameMenu
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local FFlagGameInviteInExpUserListExposure = require(GameInvite.Flags.FFlagGameInviteInExpUserListExposure)
local FStringGameInviteInExpIxpLayer = require(GameInvite.Flags.FStringGameInviteInExpIxpLayer)
local isGameInviteJoinForPioneerEnabled = require(Parent.NotificationsCommon).isGameInviteJoinForPioneerEnabled

game:DefineFastFlag("GameInviteModalAnalyticsEmptyEventContextFix", false)

local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local u72 = false
local u73 = {}
u73.__index = u73

function u73.new() -- Line: 33; upvalues: u73 (val)
    return (setmetatable(
        {},
        u73
    ))
end

u73.ToggleGameInviteModalEvent = Instance.new("BindableEvent")
u73.isModalOpen = false
u73.openTrigger = nil
u73.customParams = nil
u73.placeId = nil
u73.openSession = 0

local function openDeveloperInviteModalNonBlocking(a1, a2, a3)
    -- Line: 51
    -- upvalues: ContextActionService (val), getCustomizedInvitePromptParams (val)
    -- upvalues: getCanSendAndCanCustomizeInvites (val), Cryo (val), GameInviteAnalyticsManager (val)
    local openSession = a1.openSession
    a1.customParams = nil

    a1.ToggleGameInviteModalEvent:Fire(true, false, a2)

    local ButtonB = Enum.KeyCode.ButtonB
    local Backspace = Enum.KeyCode.Backspace

    ContextActionService:BindCoreAction(
        "hideGameInviteModal",
        function(a1_2, a2) -- Line: 56; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1:closeModal()
            end
        end,
        false,
        ButtonB,
        Backspace
    )

    task.spawn(function()
        -- Line: 62
        -- upvalues: getCustomizedInvitePromptParams (upval), a3 (val), a2 (val)
        -- upvalues: getCanSendAndCanCustomizeInvites (upval), a1 (val), openSession (val), Cryo (upval)
        -- upvalues: GameInviteAnalyticsManager (upval)
        local v1 = getCustomizedInvitePromptParams(a3, a2.trigger, getCanSendAndCanCustomizeInvites)

        if a1.isModalOpen and a1.openSession == openSession then
            a1.customParams = v1

            if not v1 then
                a1:closeModal()
                return
            end

            local v2 = false

            if v1.launchData ~= nil then
                v2 = v1.launchData ~= ""
            end

            local v3 = false

            if v1.promptMessage ~= nil then
                v3 = v1.promptMessage ~= ""
            end

            local v4 = false

            if v1.inviteMessageId ~= nil then
                v4 = v1.inviteMessageId ~= ""
            end

            if v2 or v3 or v4 then
                a1.ToggleGameInviteModalEvent:Fire(true, false, (Cryo.Dictionary.join(a2, v1)))
            end

            GameInviteAnalyticsManager:sendGameInviteModalEvent(
                a2.trigger,
                {
                    action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
                    is_launch_data_provided = v2,
                    is_prompt_customized = v3,
                    is_invite_message_id_provided = v4,
                    place_id = a2.rootPlaceId,
                }
            )
        end
    end)
end

function u73.openModal(a1, a2, a3)
    -- Line: 98
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), u72 (ref), GameInvite (val), isTriggerDDI (val)
    -- upvalues: openDeveloperInviteModalNonBlocking (val), getCustomizedInvitePromptParams (val)
    -- upvalues: getCanSendAndCanCustomizeInvites (val), Cryo (val), GameInviteAnalyticsManager (val)
    -- upvalues: FFlagGameInviteInExpUserListExposure (val), isTriggerGameMenu (val)
    -- upvalues: isGameInviteJoinForPioneerEnabled (val), IXPServiceWrapper (val), FStringGameInviteInExpIxpLayer (val)
    -- upvalues: ContextActionService (val)
    if a1.isModalOpen then
        if isTriggerDDI(a2.trigger) then
            a1:invokeGameInvitePromptClosed()
        end

        return
    end

    a1.isModalOpen = true

    if FFlagKeepSideSheetOpenBesideMenu then
        u72 = require(GameInvite.utils.inviteFriendsBesideSideSheet).isInviteFriendsClaimedBesideSideSheet()
    end

    a1.openSession = a1.openSession + 1
    a1.openTrigger = a2.trigger
    local rootPlaceId = a2.rootPlaceId or tostring(game.PlaceId)
    a1.placeId = rootPlaceId

    if isTriggerDDI(a2.trigger) then
        openDeveloperInviteModalNonBlocking(a1, a2, a3)
        return
    end

    local v1 = false
    local v2 = false
    local v3 = false

    if not isTriggerDDI(a2.trigger) then
        a1.ToggleGameInviteModalEvent:Fire(true, false, a2)

        if FFlagGameInviteInExpUserListExposure
            and isTriggerGameMenu(a2.trigger)
            and not isGameInviteJoinForPioneerEnabled then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringGameInviteInExpIxpLayer)
        end

        if game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
            GameInviteAnalyticsManager:sendGameInviteModalEvent(
                a2.trigger,
                {
                    action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
                    is_launch_data_provided = v1,
                    is_prompt_customized = v2,
                    is_invite_message_id_provided = v3,
                    place_id = a2.rootPlaceId,
                }
            )
        end
    else
        a1.ToggleGameInviteModalEvent:Fire(true, true, a2)

        local v4 = getCustomizedInvitePromptParams(a3, a2.trigger, getCanSendAndCanCustomizeInvites)
        a1.customParams = v4

        if not v4 then
            a1:closeModal()
        else
            local v5 = false

            if v4.launchData ~= nil then
                v5 = v4.launchData ~= ""
            end

            v1 = v5
            v5 = false

            if v4.promptMessage ~= nil then
                v5 = v4.promptMessage ~= ""
            end

            v2 = v5
            v5 = false

            if v4.inviteMessageId ~= nil then
                v5 = v4.inviteMessageId ~= ""
            end

            a1.ToggleGameInviteModalEvent:Fire(true, false, (Cryo.Dictionary.join(a2, v4)))

            if game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
                GameInviteAnalyticsManager:sendGameInviteModalEvent(
                    a2.trigger,
                    {
                        action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
                        is_launch_data_provided = v1,
                        is_prompt_customized = v2,
                        is_invite_message_id_provided = v5,
                        place_id = a2.rootPlaceId,
                        hideCloseButton = a2.hideCloseButton,
                    }
                )
            end
        end
    end

    if not game:GetFastFlag("GameInviteModalAnalyticsEmptyEventContextFix") then
        GameInviteAnalyticsManager:sendGameInviteModalEvent(
            a2.trigger,
            {
                action_type = GameInviteAnalyticsManager.ActionType.ModalOpen,
                is_launch_data_provided = v1,
                is_prompt_customized = v2,
                is_invite_message_id_provided = v3,
                place_id = a2.rootPlaceId,
            }
        )
    end

    local ButtonB = Enum.KeyCode.ButtonB
    local Backspace = Enum.KeyCode.Backspace

    ContextActionService:BindCoreAction(
        "hideGameInviteModal",
        function(a1_2, a2) -- Line: 176; upvalues: a1 (val)
            if a2 == Enum.UserInputState.Begin then
                a1:closeModal()
            end
        end,
        false,
        ButtonB,
        Backspace
    )
end

function u73:closeModal(a2)
    -- Line: 189
    -- upvalues: isTriggerDDI (val), GameInviteAnalyticsManager (val), ContextActionService (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), u72 (ref), GameInvite (val)
    -- types: self: table, a2: number?
    if self.isModalOpen then
        local v1
        local v2 = false
        local v3 = false
        local v4 = false

        if isTriggerDDI(self.openTrigger) then
            if self.customParams then
                v1 = false

                if self.customParams.launchData ~= nil then
                    v1 = self.customParams.launchData ~= ""
                end

                v2 = v1
                v1 = false

                if self.customParams.promptMessage ~= nil then
                    v1 = self.customParams.promptMessage ~= ""
                end

                v3 = v1
                v1 = false

                if self.customParams.inviteMessageId ~= nil then
                    v1 = self.customParams.inviteMessageId ~= ""
                end

                v4 = v1
            end

            self:invokeGameInvitePromptClosed()
        end

        GameInviteAnalyticsManager:sendGameInviteModalEvent(
            self.openTrigger,
            {
                action_type = GameInviteAnalyticsManager.ActionType.ModalClose,
                is_launch_data_provided = v2,
                is_prompt_customized = v3,
                is_invite_message_id_provided = v4,
                max_recipient_row_number = a2,
                place_id = self.placeId,
            }
        )

        ContextActionService:UnbindCoreAction("hideGameInviteModal")

        self.isModalOpen = false
        self.openSession = self.openSession + 1
        self.openTrigger = nil
        self.placeId = nil

        if FFlagKeepSideSheetOpenBesideMenu then
            v1 = u72
            u72 = false
            local inviteFriendsBesideSideSheet = require(GameInvite.utils.inviteFriendsBesideSideSheet)

            if not v1 then
                inviteFriendsBesideSideSheet.dropInviteFriendsClaimBesideSideSheet()
            else
                inviteFriendsBesideSideSheet.releaseInviteFriendsBesideSideSheet()
            end
        end
    end

    self.ToggleGameInviteModalEvent:Fire(false)
end

function u73.closeModalKeepingSideSheet(a1)
    -- Line: 239
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), GameInvite (val)
    if a1.isModalOpen and FFlagKeepSideSheetOpenBesideMenu then
        require(GameInvite.utils.inviteFriendsBesideSideSheet).dropInviteFriendsClaimBesideSideSheet()
    end

    a1:closeModal()
end

function u73.isGameModalOpen(a1) -- Line: 246
    return a1.isModalOpen
end

function u73.invokeGameInvitePromptClosed(a1) -- Line: 250; upvalues: SocialService (val), Players (val)
    if SocialService and Players.LocalPlayer then
        SocialService:InvokeGameInvitePromptClosed(
            Players.LocalPlayer,
            {}
        )
    end
end

return (u73.new())