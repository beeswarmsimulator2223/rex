-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AvatarSwitcher.AvatarSwitcherEntrypoint
-- Decompile time: 6.22 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local MappedSignal = ChromeUtils.MappedSignal
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local AvatarSwitcherChromeWrapper = require(Chrome.Integrations.AvatarSwitcher.AvatarSwitcherChromeWrapper)
local AvatarSwitcherIcon = require(Chrome.Integrations.AvatarSwitcher.AvatarSwitcherIcon)
local Url = (require(CorePackages.Workspace.Packages.Http)).Url
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagChromeWindowSignalConstraintsToggle = SharedFlags.FFlagChromeWindowSignalConstraintsToggle
local FFlagRemoveAvatarSwitcherIfUnsupported = SharedFlags.FFlagRemoveAvatarSwitcherIfUnsupported
local FFlagAvatarWorkshopReplacesAvatarSwitcher = SharedFlags.FFlagAvatarWorkshopReplacesAvatarSwitcher
local u87 = MappedSignal.new(
    Service:onIntegrationStatusChanged(),
    function() -- Line: 28; upvalues: Service (val), Constants (val)
        return Service:isWindowOpen(Constants.AVATAR_SWITCHER_ID)
    end
)
local u91 = if not FFlagRemoveAvatarSwitcherIfUnsupported then
    nil
else
    Url.AVATAR_URL .. "v2/avatar/experience/get-experience-avatar-support"
local u104 = if not FFlagChromeWindowSignalConstraintsToggle then
    WindowSizeSignal.new(844, 754, false)
else
    WindowSizeSignal.new(844, 754, false, true)
local CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All)

if not CoreGuiEnabled then
    CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.AvatarSwitcher)
end

local function getInitialAvailability()
    -- Line: 46
    -- upvalues: CoreGuiEnabled (ref), FFlagRemoveAvatarSwitcherIfUnsupported (val), Service (val)
    if CoreGuiEnabled and not FFlagRemoveAvatarSwitcherIfUnsupported then
        return Service.AvailabilitySignal.Available
    end

    return Service.AvailabilitySignal.Unavailable
end

local v1 = {cachePosition = true, draggable = true}
local Available = if not CoreGuiEnabled then
    Service.AvailabilitySignal.Unavailable
else
    if FFlagRemoveAvatarSwitcherIfUnsupported then
        Service.AvailabilitySignal.Unavailable
    else
        Service.AvailabilitySignal.Available
v1.initialAvailability = Available
v1.id = Constants.AVATAR_SWITCHER_ID
v1.label = if not FFlagAvatarWorkshopReplacesAvatarSwitcher then
    "Feature.AvatarSwitcher.Heading.SwitchAvatar"
else
    "CommonUI.Features.Label.Avatar"
v1.sideSheetPlacement = SideSheetPlacement.AboveFold
v1.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.WindowBesideSheet

function v1.activated(a1) -- Line: 61; upvalues: Service (val), Constants (val)
    Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
end

v1.isActivated = u87
v1.windowSize = u104
v1.components = {
    Icon = function() -- Line: 69; upvalues: React (val), AvatarSwitcherIcon (val), u87 (val)
        return React.createElement(
            AvatarSwitcherIcon,
            {isActive = u87}
        )
    end,
    Window = function() -- Line: 75; upvalues: React (val), AvatarSwitcherChromeWrapper (val), u104 (val)
        return React.createElement(
            AvatarSwitcherChromeWrapper,
            {maxWindowWidth = 844, maxWindowHeight = 754, windowSize = u104}
        )
    end,
}
local u215 = Service:register(v1)
local u220 = not FFlagRemoveAvatarSwitcherIfUnsupported

local function updateAvatarSwitcherAvailability()
    -- Line: 89
    -- upvalues: CoreGuiEnabled (ref), u220 (ref), u215 (val), Service (val), Constants (val)
    if CoreGuiEnabled and u220 then
        u215.availability:available()
        return
    end

    if Service:isWindowOpen(Constants.AVATAR_SWITCHER_ID) then
        Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
    end

    u215.availability:unavailable()
end

ChromeUtils.setCoreGuiAvailability(
    u215,
    Enum.CoreGuiType.AvatarSwitcher,
    function(a1) -- Line: 101; upvalues: CoreGuiEnabled (ref), u220 (ref), u215 (val), Service (val), Constants (val)
        if a1 and u220 then
            u215.availability:available()
            return
        end

        if Service:isWindowOpen(Constants.AVATAR_SWITCHER_ID) then
            Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
        end

        u215.availability:unavailable()
    end
)

if FFlagRemoveAvatarSwitcherIfUnsupported then
    task.spawn(function()
        -- Line: 108
        -- upvalues: HttpRbxApiService (val), u91 (val), HttpService (val), u220 (ref), CoreGuiEnabled (ref), u215 (val)
        -- upvalues: Service (val), Constants (val)
        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        local success, err = pcall(function()
            -- Line: 114
            -- upvalues: HttpRbxApiService (upval), u91 (upval), HttpService (upval)
            local AsyncFullUrl = HttpRbxApiService:GetAsyncFullUrl(u91)
            return HttpService:JSONDecode(AsyncFullUrl)
        end)

        if success and err and err.experienceAvatarSupportType ~= 0 then
            u220 = true

            if CoreGuiEnabled and u220 then
                u215.availability:available()
                return
            end

            if Service:isWindowOpen(Constants.AVATAR_SWITCHER_ID) then
                Service:toggleWindow(Constants.AVATAR_SWITCHER_ID)
            end

            u215.availability:unavailable()
        end
    end)
end

return u215