-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Connect.registerConnectIntegration
-- Decompile time: 7.96 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local ConnectIcon = require(script.Parent.ConnectIcon)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local ChromeIntegrationUtils = require(Chrome.Integrations.ChromeIntegrationUtils)
local LocalStore = require(Chrome.ChromeShared.Service.LocalStore)
local MappedSignal = ChromeUtils.MappedSignal
local GetFStringConnectTooltipLocalStorageKey = require(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey)
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Symbol = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local u94 = game:DefineFastFlag("AppChatInExpUseUnibarNotification", false)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagAppChatDistinctUnibarEntryPoint = SharedFlags.FFlagAppChatDistinctUnibarEntryPoint
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local ChatEntryPointNames = require(CorePackages.Workspace.Packages.SocialCommon).Enums.ChatEntryPointNames
local u115 = MappedSignal.new(
    InExperienceAppChatModal.default.visibilitySignal.Event,
    function() -- Line: 38; upvalues: InExperienceAppChatModal (val)
        return InExperienceAppChatModal:getVisible()
    end
)

return function(a1, a2)
    -- Line: 42
    -- upvalues: GetFFlagIsSquadEnabled (val), FFlagAppChatDistinctUnibarEntryPoint (val), ChatEntryPointNames (val)
    -- upvalues: Service (val), SideSheetPlacement (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: SideSheetOpenBehavior (val), UniversalAppPolicy (val), InExperienceSideSheet (val)
    -- upvalues: InExperienceAppChatModal (val), Responsive (val), FocusUtils (val), ChromeIntegrationUtils (val)
    -- upvalues: LocalStore (val), GetFStringConnectTooltipLocalStorageKey (val), u115 (val), React (val)
    -- upvalues: ConnectIcon (val), u94 (val), Symbol (val), MouseIconOverrideService (val)
    -- types: a1: string, a2: number
    local u4 = false

    if a1 == "connect_unibar" then
        u4 = GetFFlagIsSquadEnabled()
    end

    local ChromeUnibar = if not FFlagAppChatDistinctUnibarEntryPoint then
        nil
    else
        if a1 ~= "connect_unibar" then nil else ChatEntryPointNames.ChromeUnibar
    local v1 = {id = a1}
    local Unibar = if a1 ~= "connect_unibar" then
        SideSheetPlacement.BelowFold
    else
        SideSheetPlacement.Unibar
    v1.sideSheetPlacement = Unibar
    v1.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
        nil
    else
        SideSheetOpenBehavior.WindowBesideSheet
    v1.label = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
        "Feature.Squads.Label.Party"
    else
        "Feature.Chat.Title.FriendsChat"

    function v1.activated()
        -- Line: 60
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceSideSheet (upval)
        -- upvalues: InExperienceAppChatModal (upval), Responsive (upval), FocusUtils (upval), ChromeUnibar (val)
        -- upvalues: ChromeIntegrationUtils (upval), LocalStore (upval), GetFStringConnectTooltipLocalStorageKey (upval)
        local v1 = FFlagKeepSideSheetOpenBesideMenu
            and (InExperienceSideSheet.getWindowShownBesideSideSheet(false))
                == InExperienceSideSheet.Constants.IntegrationIds.ConnectDropdown

        if not InExperienceAppChatModal:getVisible() then
            if not v1 then
                ChromeIntegrationUtils.dismissRobloxMenuAndRun(function()
                    -- Line: 72
                    -- upvalues: Responsive (upval), FocusUtils (upval), InExperienceAppChatModal (upval)
                    -- upvalues: ChromeUnibar (upval)
                    if (Responsive.GetInputModeStore(false).getLastInputType(false))
                        == Responsive.Input.Directional then
                        FocusUtils.FocusOffChrome()
                    end

                    local v1 = ChromeUnibar
                    InExperienceAppChatModal.default:setVisible(true, v1)
                end)
            else
                if (Responsive.GetInputModeStore(false).getLastInputType(false))
                    == Responsive.Input.Directional then
                    FocusUtils.FocusOffChrome()
                end

                local v2 = ChromeUnibar
                InExperienceAppChatModal.default:setVisible(true, v2)
            end
        elseif not v1 then
            InExperienceAppChatModal.default:setVisible(false)
        end

        LocalStore.storeForLocalPlayer(GetFStringConnectTooltipLocalStorageKey(), true)
    end

    v1.isActivated = u115
    local v2 = {
        Icon = function(a1_2) -- Line: 92; upvalues: React (upval), ConnectIcon (upval), a1 (val), u94 (upval), u4 (val)
            return React.createElement(
                ConnectIcon,
                {
                    integrationId = a1,
                    isIconVisible = a1_2.visible,
                    shouldShowCustomBadge = not u94,
                    isSquadIndicatorEnabled = u4,
                }
            )
        end,
    }
    v1.components = v2
    v1.initialAvailability = a2
    local u63 = Service:register(v1)

    if u94 then
        if not u4 then
            local function updateUnreadMessageCount(a1) -- Line: 129; upvalues: u63 (val)
                if a1 == 0 then
                    u63.notification:clear()
                    return
                end

                u63.notification:fireCount(a1)
            end

            InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(function(a1)
                -- Line: 137
                -- upvalues: u63 (val)
                if a1 == 0 then
                    u63.notification:clear()
                    return
                end

                u63.notification:fireCount(a1)
            end)

            local unreadCount_2 = InExperienceAppChatModal.default.unreadCount

            if unreadCount_2 ~= 0 then
                u63.notification:fireCount(unreadCount_2)
            else
                u63.notification:clear()
            end
        else
            local function updateNotificationBadge(a1, a2)
                -- Line: 107
                -- upvalues: u63 (val)
                -- types: a1: number, a2: boolean
                if a1 ~= 0 and not a2 then
                    u63.notification:fireCount(a1)
                    return
                end

                u63.notification:clear()
            end

            InExperienceAppChatModal.default.currentSquadIdSignal.Event:Connect(function(a1)
                -- Line: 116
                -- upvalues: InExperienceAppChatModal (upval), u63 (val)
                local unreadCount = InExperienceAppChatModal.default.unreadCount
                local v1 = a1 ~= ""

                if unreadCount ~= 0 and not v1 then
                    u63.notification:fireCount(unreadCount)
                    return
                end

                u63.notification:clear()
            end)

            InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(function(a1)
                -- Line: 120
                -- upvalues: InExperienceAppChatModal (upval), u63 (val)
                local v1 = InExperienceAppChatModal.default.currentSquadId ~= ""

                if a1 ~= 0 and not v1 then
                    u63.notification:fireCount(a1)
                    return
                end

                u63.notification:clear()
            end)

            local unreadCount = InExperienceAppChatModal.default.unreadCount
            v2 = InExperienceAppChatModal.default.currentSquadId ~= ""

            if unreadCount == 0 then
                u63.notification:clear()
            elseif not v2 then
                u63.notification:fireCount(unreadCount)
            else
                u63.notification:clear()
            end
        end
    end

    local InExperienceRobloxConnect = Symbol.named("InExperienceRobloxConnect")
    InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1)
        -- Line: 147
        -- upvalues: MouseIconOverrideService (upval), InExperienceRobloxConnect (val)
        if a1 then
            MouseIconOverrideService.push(InExperienceRobloxConnect, Enum.OverrideMouseIconBehavior.ForceShow)
            return
        end

        MouseIconOverrideService.pop(InExperienceRobloxConnect)
    end)

    return u63
end