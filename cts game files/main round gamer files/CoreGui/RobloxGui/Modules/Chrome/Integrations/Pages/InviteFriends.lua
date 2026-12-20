-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Pages.InviteFriends
-- Decompile time: 3.77 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local GameInviteModalManager = require(CorePackages.Workspace.Packages.GameInvite).GameInviteModalManager
local FFlagGameInviteInExpJoinOrInviteLabel = require(CorePackages.Workspace.Packages.GameInvite.FFlagGameInviteInExpJoinOrInviteLabel)
local isPlatformInviteUIEnabled = require(CorePackages.Workspace.Packages.GameInvite.isPlatformInviteUIEnabled)
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local Signal = AppCommonLib.Signal
local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)
local IntegrationIds = require(CorePackages.Workspace.Packages.InExperienceSideSheet).Constants.IntegrationIds
local u85 = Signal.new()
local u89 = MappedSignal.new(
    u85,
    function() -- Line: 31; upvalues: GameInviteModalManager (val)
        return GameInviteModalManager:isGameModalOpen()
    end
)

GameInviteModalManager.ToggleGameInviteModalEvent.Event:Connect(function() -- Line: 34; upvalues: u85 (val)
    u85:fire()
end)

local function shouldShowInviteFriends() -- Line: 38; upvalues: RunService (val), Players (val)
    local v1 = not RunService:IsStudio()

    if v1 then
        v1 = false

        if Players.LocalPlayer ~= nil then
            v1 = 0 < Players.LocalPlayer.UserId
        end
    end

    return v1
end

local v1 = {}
local v2 = not RunService:IsStudio()

if v2 then
    v2 = false

    if Players.LocalPlayer ~= nil then
        v2 = 0 < Players.LocalPlayer.UserId
    end
end

local Available = if not v2 then
    Service.AvailabilitySignal.Unavailable
else
    Service.AvailabilitySignal.Available
v1.initialAvailability = Available
v1.id = IntegrationIds.InviteFriends
v1.label = if not FFlagGameInviteInExpJoinOrInviteLabel then
    "CoreScripts.InGameMenu.PageTitle.InviteFriends"
else
    if isPlatformInviteUIEnabled() then
        "CoreScripts.InGameMenu.PageTitle.InviteFriends"
    else
        "CoreScripts.InGameMenu.PageTitle.JoinOrInvite"
v1.sideSheetPlacement = SideSheetPlacement.AboveFold
v1.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.WindowBesideSheet
v1.activated = InGameMenuIntegrationUtils.toggleInviteFriendsPage
v1.isActivated = u89
v1.components = {
    Icon = function() -- Line: 55; upvalues: CommonIcon (val), u89 (val)
        return CommonIcon("PersonArrowFromBottomRight", nil, u89)
    end,
}

return Service:register(v1)