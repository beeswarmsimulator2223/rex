-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarGeneration.SelfieConsent
-- Decompile time: 0.83 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local v1 = require(CorePackages.Workspace.Packages.SelfieConsent).SelfieConsentDialog.createDialog()

v1.mountCoreUI(RobloxGui)

return v1