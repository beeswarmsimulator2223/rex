-- Script path: game:GetService("CoreGui").RobloxGui.Modules.shouldSaveScreenshotToAlbum
-- Decompile time: 1.46 ms

local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local GetFFlagScreenshotHudApi = require(RobloxGui.Modules.Flags.GetFFlagScreenshotHudApi)

return function()
    -- Line: 9
    -- upvalues: UserInputService (val), GetFFlagScreenshotHudApi (val), CachedPolicyService (val)
    local Platform = UserInputService:GetPlatform()
    local v1 = true

    if Platform ~= Enum.Platform.IOS then
        v1 = Platform == Enum.Platform.Android
    end

    local v2 = false

    if GetFFlagScreenshotHudApi() and v1 and not CachedPolicyService:IsSubjectToChinaPolicies() then
        v2 = true
    end

    return v2
end