-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Flags
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("AppShortcutBar")).Parent
local AppUserLayers = (require(Parent.ExperimentLayers)).AppUserLayers

return {
    FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled = game:DefineFastFlag("EnableStickyShortcutBarOnAllPlatformsIxpEnabled", false),
    FStringEnableStickyShortcutBarOnAllPlatformsIxpLayer = game:DefineFastString("EnableStickyShortcutBarOnAllPlatformsIxpLayer", AppUserLayers.UnifyShortcutBarExposureLayer),
    FFlagStickyShortcutBarTvRemoteWithGamepad = game:DefineFastFlag("StickyShortcutBarTvRemoteWithGamepad", false),
    FFlagShortcutBarPlatformGamepadIcons = game:DefineFastFlag("ShortcutBarPlatformGamepadIcons", false),
    FFlagUnifyShortcutBarExposureTelemetry = game:DefineFastFlag("UnifyShortcutBarExposureTelemetry", false),
}