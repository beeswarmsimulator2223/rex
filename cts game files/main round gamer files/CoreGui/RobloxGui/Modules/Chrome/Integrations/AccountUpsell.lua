-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AccountUpsell
-- Decompile time: 2.18 ms

local v1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local AccountUpgrade = require(CorePackages.Workspace.Packages.AccountUpgrade)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local Service = require(Chrome.Service)
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch
local React = require(CorePackages.Packages.React)
local Pioneer = AccountUpgrade.AccountUpgradeFlow.Pioneer
local u60 = nil

local function openAccountUpsell() -- Line: 17; upvalues: AccountUpgrade (val), Pioneer (val), u60 (ref)
    if AccountUpgrade.InExperienceController.mount({
        flow = Pioneer,
        onComplete = function(a1) -- Line: 20; upvalues: u60 (upval)
            if a1.reason == "success" then
                if u60 then
                    u60.availability:unavailable()
                end
            end
        end,
    })
        == "already_mounted" then
        AccountUpgrade.InExperienceController.unmount()
    end
end

if not isPioneerLaunch() then
    v1 = nil
else
    v1 = {
        id = "AccountUpsell",
        label = "CoreScripts.InGameMenu.UnlockMore.Title",
        activated = function() -- Line: 43
        end,
        sideSheetPlacement = Chrome_2.Enums.SideSheetPlacement.ScrollableContentBottom,
    }
    v1.components = {
        Widget = function(a1) -- Line: 31; upvalues: React (val), InExperienceSideSheet (val), openAccountUpsell (val)
            return React.createElement(
                InExperienceSideSheet.AccountUpsell,
                {
                    layoutOrder = a1.layoutOrder,
                    placement = a1.placement,
                    onActivated = openAccountUpsell,
                }
            )
        end,
    }
end

if v1 then
    v1.initialAvailability = Service.AvailabilitySignal.Unavailable
    local u59 = Service:register(v1)
    u60 = u59

    task.spawn(function() -- Line: 56; upvalues: AccountUpgrade (val), Pioneer (val), u59 (val)
        if AccountUpgrade.Eligibility.getAvailability(Pioneer).granted then
            u59.availability:available()
        end
    end)
end

return u60 or {}