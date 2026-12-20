-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.SharedConstants
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("BugReporting")).Parent
local InfoNames = require(Parent.SystemInfoProtocol).SystemInfoProtocol.InfoNames

return {
    ISSUE_CHANNEL = "internal-in-app",
    WASM_ISSUE_CHANNEL = "wasm-in-app",
    SCREENSHOT_BUCKET = "InternalInAppBugReporting",
    SCREENSHOT_URN_PREFIX = "urn:roblox:moderationscreenshot:InternalInAppBugReporting",
    SCREEN_SUMMARY_KEY = "screen",
    DEVICE_SUMMARY_ORDERED_KEYS = {
        InfoNames.APP_VERSION,
        InfoNames.DEVICE_NAME,
        InfoNames.SYSTEM_VERSION,
        "screen",
    },
}