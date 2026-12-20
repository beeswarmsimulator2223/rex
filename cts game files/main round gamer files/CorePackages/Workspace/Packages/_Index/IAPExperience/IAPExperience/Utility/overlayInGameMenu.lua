-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.overlayInGameMenu
-- Decompile time: 0.81 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)
local FFlagKeepSideSheetOpenBesideMenu = (require(Parent.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu

return function(a1)
    -- Line: 9
    -- upvalues: AppCommonLib (val), FFlagKeepSideSheetOpenBesideMenu (val), Parent (val), React (val)
    if not AppCommonLib.IsVRAppBuild() and not AppCommonLib.isTenFootInterface() then
        local PurchasePromptDisplayOrder = 10

        if FFlagKeepSideSheetOpenBesideMenu then
            PurchasePromptDisplayOrder = require(Parent.InExperienceSideSheetStore.Constants).PurchasePromptDisplayOrder
        end

        return React.createElement(
            "ScreenGui",
            {
                Enabled = true,
                IgnoreGuiInset = true,
                ZIndexBehavior = Enum.ZIndexBehavior.Global,
                DisplayOrder = PurchasePromptDisplayOrder,
            },
            {Component = a1}
        )
    end

    return a1
end