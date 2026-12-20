-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Thunks.NavigateUp
-- Decompile time: 1.22 ms

local Parent = script.Parent.Parent
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local Pages = require(Parent.Components.Pages)

return function(a1) -- Line: 5; upvalues: SetCurrentPage (val), Pages (val)
    a1:dispatch((SetCurrentPage(Pages.pagesByKey[(a1:getState()).menuPage].parentPage)))
end