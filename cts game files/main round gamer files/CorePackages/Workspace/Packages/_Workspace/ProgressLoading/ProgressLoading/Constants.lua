-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Constants
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
local v1 = game:DefineFastInt("ProgressLoadingBarMaxWidth", 636)
local v2 = game:DefineFastInt("ProgressLoadingBarMargin", 20)
local v3 = game:DefineFastInt("ProgressLoadingDisplayOrder", 20)
local v4 = if not require(Parent.SharedFlags).FFlagIncreaseLoadingScreenOrder then 7 else 8

return {
    LOADING_SCREEN_FADE_OUT_SECONDS = 0.6,
    PROGRESS_BAR_MAX_WIDTH = v1,
    PROGRESS_BAR_MARGIN = v2,
    DISPLAY_ORDER = v3,
    LOADING_SCREEN_DISPLAY_ORDER = v4,
    RATING_DISPLAY_ORDER = v4 + 2,
}