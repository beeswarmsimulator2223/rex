-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.CloseMenu
-- Decompile time: 0.83 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)

return function(a1)
    -- Line: 9
    -- upvalues: GuiService (val), SetMenuOpen (val), SetCurrentPage (val), Constants (val), SendAnalytics (val)
    GuiService:SetMenuIsOpen(false, "InGameMenu")

    GuiService.SelectedCoreObject = nil
    a1:dispatch((SetMenuOpen(false)))
    a1:dispatch((SetCurrentPage(Constants.InitalPageKey)))

    SendAnalytics(
        Constants.AnalyticsMenuCloseName,
        Constants.AnalyticsMenuActionName,
        {}
    )
end