-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppSystemBar.AppSystemBar.Constants
-- Decompile time: 0.39 ms

local Parent = (script:FindFirstAncestor("AppSystemBar")).Parent
return {
    TOP_BAR_SIZE = 64,
    GAMEPAD_BOTTOM_BAR_SIZE = 72,
    BOTTOM_BAR_SIZE = if not require(Parent.SharedFlags).FFlagShrinkAppNavBar then 64 else 52,
}