-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Thunks.OpenMenu
-- Decompile time: 2.02 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent_2 = script.Parent.Parent
local Actions = Parent_2.Actions
local Parent = Parent_2.Parent
local EventStream = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local Analytics = require(Parent_2.Analytics)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local BackpackScript = if FFlagEnableNewBackpack then nil else require(Parent.BackpackScript)
local ShowMenu = require(Actions.ShowMenu)
local u72 = (Analytics.new()):withEventStream((EventStream.new(RbxAnalyticsService)))

return function(a1)
    -- Line: 23
    -- upvalues: GuiService (val), VRService (val), FFlagEnableNewBackpack (val), Features (val), BackpackScript (val)
    -- upvalues: u72 (val), ShowMenu (val)
    return function(a1)
        -- Line: 24
        -- upvalues: GuiService (upval), VRService (upval), FFlagEnableNewBackpack (upval), Features (upval)
        -- upvalues: BackpackScript (upval), u72 (upval), ShowMenu (upval)
        if GuiService.MenuIsOpen then
            if not VRService.VREnabled then
                return
            else
                GuiService:SetMenuIsOpen(false, "VRMenu")
            end
        end

        if FFlagEnableNewBackpack then
            Features.setVisibility(Features.FeatureName.Backpack, false)

            if Features.getVisibility(Features.FeatureName.Backpack) then
                return
            end

            u72:onMenuOpened()
            a1:dispatch((ShowMenu()))

            return
        end

        if BackpackScript.IsOpen then
            BackpackScript.OpenClose()
        end

        if BackpackScript.IsOpen then
            return
        end

        u72:onMenuOpened()
        a1:dispatch((ShowMenu()))
    end
end