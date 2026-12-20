-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.Shared.shopOverflowConstants
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local IconName = require(Parent.Foundation).Enums.IconName

return {
    REPORT_ICON = "icons/actions/feedback",
    REPORT_MENU_ITEM_ID = "report",
    CONTENT_PERSONALIZATION_MENU_ITEM_ID = "personalization",
    OVERFLOW_ICON = IconName.ThreeDotsHorizontal,
    CONTENT_PERSONALIZATION_ICON = IconName.Gear,
}