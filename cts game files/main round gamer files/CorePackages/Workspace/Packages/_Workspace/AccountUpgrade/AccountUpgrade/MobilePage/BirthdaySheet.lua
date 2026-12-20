-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.BirthdaySheet
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("AccountUpgrade")).Parent
local React = require(Parent.React)
local BirthdaySheetView = require(script.Parent.BirthdaySheetView)
local useBirthdaySheetViewModel = require(script.Parent.useBirthdaySheetViewModel)

local function OpenSheet(a1)
    -- Line: 18
    -- upvalues: useBirthdaySheetViewModel (val), React (val), BirthdaySheetView (val)
    return React.createElement(BirthdaySheetView, (useBirthdaySheetViewModel(a1)))
end

return function(a1) -- Line: 25; upvalues: React (val), OpenSheet (val)
    if not a1.isOpen then
        return nil
    end

    return React.createElement(OpenSheet, a1)
end