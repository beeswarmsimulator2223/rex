-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Party.registerPartyIntegration
-- Decompile time: 4.78 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local PartyIcon = require(script.Parent.PartyIcon)
local Service = require(Chrome.Service)
local ChromeIntegrationUtils = require(Chrome.Integrations.ChromeIntegrationUtils)
local GetFStringConnectTooltipLocalStorageKey = require(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey)
local LocalStore = require(Chrome.ChromeShared.Service.LocalStore)
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local React = require(CorePackages.Packages.React)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
local FFlagAppChatDistinctUnibarEntryPoint = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAppChatDistinctUnibarEntryPoint
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagShowPartyEntrypointInSideSheet = require(Chrome.Flags.FFlagShowPartyEntrypointInSideSheet)
local u107 = MappedSignal.new(
    InExperienceAppChatModal.default.visibilitySignal.Event,
    function() -- Line: 35; upvalues: InExperienceAppChatModal (val)
        return InExperienceAppChatModal:getVisible()
    end
)

return function(a1, a2)
    -- Line: 39
    -- upvalues: Service (val), FFlagShowPartyEntrypointInSideSheet (val), SideSheetPlacement (val)
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), SideSheetOpenBehavior (val), InExperienceAppChatModal (val)
    -- upvalues: ChromeIntegrationUtils (val), Responsive (val), FocusUtils (val)
    -- upvalues: FFlagAppChatDistinctUnibarEntryPoint (val), ChatEntryPointNames (val), LocalStore (val)
    -- upvalues: GetFStringConnectTooltipLocalStorageKey (val), u107 (val), React (val), PartyIcon (val), Symbol (val)
    -- upvalues: MouseIconOverrideService (val)
    -- types: a1: string, a2: number
    local v1 = {label = "Feature.Squads.Label.Party", id = a1}
    local Unibar = if not FFlagShowPartyEntrypointInSideSheet then
        SideSheetPlacement.None
    else
        SideSheetPlacement.Unibar
    v1.sideSheetPlacement = Unibar
    v1.sideSheetOpenBehavior = if not FFlagShowPartyEntrypointInSideSheet then
        nil
    else
        if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.WindowBesideSheet

    function v1.activated()
        -- Line: 49
        -- upvalues: InExperienceAppChatModal (upval), ChromeIntegrationUtils (upval), Responsive (upval)
        -- upvalues: FocusUtils (upval), FFlagAppChatDistinctUnibarEntryPoint (upval), ChatEntryPointNames (upval)
        -- upvalues: LocalStore (upval), GetFStringConnectTooltipLocalStorageKey (upval)
        if not InExperienceAppChatModal:getVisible() then
            ChromeIntegrationUtils.dismissRobloxMenuAndRun(function()
                -- Line: 53
                -- upvalues: Responsive (upval), FocusUtils (upval), FFlagAppChatDistinctUnibarEntryPoint (upval)
                -- upvalues: InExperienceAppChatModal (upval), ChatEntryPointNames (upval)
                if (Responsive.GetInputModeStore(false).getLastInputType(false))
                    == Responsive.Input.Directional then
                    FocusUtils.FocusOffChrome()
                end

                if FFlagAppChatDistinctUnibarEntryPoint then
                    InExperienceAppChatModal.default:setVisible(true, ChatEntryPointNames.ChromeUnibar)
                    return
                end

                InExperienceAppChatModal.default:setVisible(true)
            end)
        else
            InExperienceAppChatModal.default:setVisible(false)
        end

        LocalStore.storeForLocalPlayer(GetFStringConnectTooltipLocalStorageKey(), true)
    end

    v1.isActivated = u107
    v1.components = {
        Icon = function(a1_2) -- Line: 69; upvalues: React (upval), PartyIcon (upval), a1 (val)
            return React.createElement(
                PartyIcon,
                {integrationId = a1, isIconVisible = a1_2.visible}
            )
        end,
    }
    v1.initialAvailability = a2
    local v2 = Service:register(v1)
    local InExperienceRobloxParty = Symbol.named("InExperienceRobloxParty")

    InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1)
        -- Line: 81
        -- upvalues: MouseIconOverrideService (upval), InExperienceRobloxParty (val)
        if a1 then
            MouseIconOverrideService.push(InExperienceRobloxParty, Enum.OverrideMouseIconBehavior.ForceShow)
            return
        end

        MouseIconOverrideService.pop(InExperienceRobloxParty)
    end)

    return v2
end