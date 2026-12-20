-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.OpenSystemMenu
-- Decompile time: 1.86 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local SetMenuIconTooltipOpen = require(Parent.Actions.SetMenuIconTooltipOpen)

return function(a1)
    -- Line: 10
    -- upvalues: GuiService (val), SetMenuOpen (val), SetCurrentPage (val), Constants (val)
    -- upvalues: SetMenuIconTooltipOpen (val), SendAnalytics (val)
    return function(a1_2)
        -- Line: 11
        -- upvalues: GuiService (upval), SetMenuOpen (upval), SetCurrentPage (upval), Constants (upval)
        -- upvalues: SetMenuIconTooltipOpen (upval), SendAnalytics (upval), a1 (val)
        GuiService:SetMenuIsOpen(true, "InGameMenu")
        a1_2:dispatch((SetMenuOpen(true)))
        a1_2:dispatch((SetCurrentPage(Constants.MainPagePageKey)))

        if a1_2:getState().nativeClosePrompt.menuIconTooltipOpen then
            a1_2:dispatch((SetMenuIconTooltipOpen(false)))
        end

        SendAnalytics(
            Constants.AnalyticsMenuOpenName,
            Constants.AnalyticsMenuActionName,
            {source = a1}
        )
    end
end