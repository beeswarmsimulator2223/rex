-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.OpenMenu
-- Decompile time: 1.41 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local u24 = {Constants.ReportDialogKey}

return function(a1, a2)
    -- Line: 14
    -- upvalues: Constants (val), u24 (val), GuiService (val), SetMenuOpen (val), SetCurrentPage (val)
    -- upvalues: SendAnalytics (val)
    return function(a1_2)
        -- Line: 15
        -- upvalues: a2 (ref), Constants (upval), u24 (upval), GuiService (upval), SetMenuOpen (upval)
        -- upvalues: SetCurrentPage (upval), SendAnalytics (upval), a1 (val)
        if not a2 then
            a2 = Constants.defaultPageKey
        end

        if not table.find(u24, a2) then
            if a2 ~= Constants.InitalPageKey then
                GuiService:SetMenuIsOpen(true, "InGameMenu")
            end

            a1_2:dispatch((SetMenuOpen(true)))
            a1_2:dispatch((SetCurrentPage(a2)))
        end

        SendAnalytics(
            Constants.AnalyticsMenuOpenName,
            Constants.AnalyticsMenuActionName,
            {source = a1}
        )
    end
end