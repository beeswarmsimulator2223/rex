-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.NewInviteMenuExperimentManager
-- Decompile time: 2.15 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Modules = CoreGui.RobloxGui.Modules
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local GetFStringInExperienceNotificationsLayer = require(Modules.Flags.GetFStringInExperienceNotificationsLayer)
local GetFFlagEnableNewInviteMenuIXP = require(Modules.Flags.GetFFlagEnableNewInviteMenuIXP)
local GetFFlagInviteListRerank = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagInviteListRerank
local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 20; upvalues: IXPServiceWrapper (val), GetFFlagInviteListRerank (val), u32 (val)
    local v1 = {
        _styleEnabled = false,
        _customizationEnabled = false,
        _newSendEndpointEnabled = false,
        _ixpServiceWrapper = a1 or IXPServiceWrapper,
        _inviteListSortOrder = if not GetFFlagInviteListRerank() then nil else 0,
    }
    setmetatable(v1, u32)

    return v1
end

function u32.getStyleEnabled(a1) -- Line: 32
    return a1._styleEnabled
end

function u32.getCustomizationEnabled(a1) -- Line: 36
    return a1._customizationEnabled
end

function u32.getNewSendEndpointEnabled(a1) -- Line: 40
    return a1._newSendEndpointEnabled
end

if GetFFlagInviteListRerank() then
    function u32.getInviteListSortOrder(a1) -- Line: 45
        return a1._inviteListSortOrder
    end
end

function u32.initialize(a1)
    -- Line: 50
    -- upvalues: GetFFlagEnableNewInviteMenuIXP (val), GetFStringInExperienceNotificationsLayer (val)
    -- upvalues: GetFFlagInviteListRerank (val)
    if not GetFFlagEnableNewInviteMenuIXP() then
        return
    end

    task.spawn(function()
        -- Line: 55
        -- upvalues: a1 (val), GetFStringInExperienceNotificationsLayer (upval), GetFFlagInviteListRerank (upval)
        a1._ixpServiceWrapper:WaitForInitialization()

        local LayerData = a1._ixpServiceWrapper:GetLayerData((GetFStringInExperienceNotificationsLayer()))

        if LayerData then
            a1._styleEnabled = LayerData.NewInviteMenuStyleEnabled or false
            a1._customizationEnabled = LayerData.NewInviteMenuCustomizationEnabled or false
            a1._newSendEndpointEnabled = LayerData.NewInviteMenuEndpointEnabled or false
            a1._inviteListSortOrder = if not GetFFlagInviteListRerank() then
                nil
            else
                LayerData.invite_list_sort_order or 0
        end
    end)
end

u32.default = u32.new()

return u32