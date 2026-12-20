-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.SwitchServer
-- Decompile time: 3.02 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local Constants_2 = require(Chrome.ChromeShared.Unibar.Constants)
local MappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal
local SwitchServer = require(CorePackages.Workspace.Packages.SwitchServer)
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local Constants = SwitchServer.Constants
local u52 = GetSwitchServerStore(false)
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local FFlagShowSwitchServerButton = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowSwitchServerButton
local Signal = (require(CorePackages.Workspace.Packages.AppCommonLib)).Signal
local SignalsUtils = require(CorePackages.Workspace.Packages.SignalsUtils)
local u76 = false
local u78 = Signal.new()
local u82 = MappedSignal.new(
    u78,
    function() -- Line: 31; upvalues: u76 (ref)
        return u76
    end
)

SignalsUtils.createDetachedEffect(function(a1) -- Line: 35; upvalues: u52 (val), u76 (ref), u78 (val)
    local v1 = u52.isConfirmationOpen(a1)

    if u76 ~= v1 then
        u76 = v1
        u78:fire()
    end
end)

local v1 = {
    initialAvailability = Service.AvailabilitySignal.Unavailable,
    id = Constants_2.SWITCH_SERVER_ID,
    label = Constants.BUTTON.LABEL,
}
local BelowFold = if isPioneerLaunch() then
    SideSheetPlacement.SessionAction
else
    if not FFlagShowSwitchServerButton then
        SideSheetPlacement.BelowFold
    else
        SideSheetPlacement.SessionAction
v1.sideSheetPlacement = BelowFold
v1.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.CloseSheet

function v1.activated() -- Line: 51; upvalues: u52 (val)
    u52.setConfirmationOpen(true)
end

v1.isActivated = u82
v1.components = {
    Icon = function(a1) -- Line: 56; upvalues: CommonIcon (val), u82 (val)
        return CommonIcon("TwoLocationPinsConnectingArrow", nil, u82)
    end,
}
local u125 = Service:register(v1)

SignalsUtils.createDetachedEffect(function(a1)
    -- Line: 62
    -- upvalues: u52 (val), isPioneerLaunch (val), FFlagShowSwitchServerButton (val), u125 (val)
    if not u52.shouldEnableSwitchServer(a1)
        and not isPioneerLaunch()
        and not FFlagShowSwitchServerButton then
        u125.availability:unavailable()
        return
    end

    u125.availability:available()
end)

return u125