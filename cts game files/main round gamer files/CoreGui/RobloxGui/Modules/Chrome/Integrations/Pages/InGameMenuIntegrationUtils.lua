-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.InGameMenuIntegrationUtils
-- Decompile time: 3.25 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GameInviteAnalyticsManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteAnalyticsManager
local GameInviteModalManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager
local Signal = (require(CorePackages.Workspace.Packages.AppCommonLib)).Signal
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

return {
    createPageOpenSignal = function(a1) -- Line: 19; upvalues: Signal (val), MappedSignal (val), RobloxGui (val); types: a1: string
        local u1 = false
        local u4 = Signal.new()
        local v1 = MappedSignal.new(
            u4,
            function() -- Line: 22; upvalues: u1 (ref)
                return u1
            end
        )

        task.defer(function() -- Line: 26; upvalues: RobloxGui (upval), a1 (val), u1 (ref), u4 (val)
            local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
            SettingsHub.CurrentPageSignal:connect(function(a1_2)
                -- Line: 28
                -- upvalues: SettingsHub (val), a1 (upval), u1 (upval), u4 (upval)
                local v1 = SettingsHub.Instance[a1]
                local v2 = false

                if v1 ~= nil then
                    v2 = a1_2 == v1.Page.Name
                end

                u1 = v2
                u4:fire()
            end)
        end)

        return v1
    end,
    toggleIGMPage = function(a1, a2)
        -- Line: 38
        -- upvalues: RobloxGui (val), FFlagKeepSideSheetOpenBesideMenu (val), InExperienceSideSheet (val)
        -- types: a1: string, a2: boolean
        local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
        local v1 = SettingsHub.Instance[a1]
        local v2 = FFlagKeepSideSheetOpenBesideMenu
            and InExperienceSideSheet.getSideSheetVisibility(false)
                and InExperienceSideSheet.getHasRoomForPeoplePage()
                    and not InExperienceSideSheet.doesMenuPageCloseSideSheet(v1.Page.Name)

        if not SettingsHub:GetVisibility() then
            SettingsHub:SetVisibility(true, v2, v1)
            return
        end

        if a2 then
            if v2 then
                InExperienceSideSheet.registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
                return
            end

            SettingsHub:SetVisibility(false)

            return
        end

        if v2 then
            SettingsHub:SwitchToPage(v1, true, nil, true)
            return
        end

        SettingsHub:SwitchToPage(v1, true)
    end,
    toggleInviteFriendsPage = function() -- Line: 68; upvalues: GameInviteModalManager (val), RobloxGui (val), GameInviteAnalyticsManager (val)
        if GameInviteModalManager:isGameModalOpen() then
            GameInviteModalManager:closeModal()
            return
        end

        local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
        GameInviteAnalyticsManager:withButtonName(GameInviteAnalyticsManager.ButtonName.SettingsHub)
        SettingsHub:InviteToGame()
    end,
}