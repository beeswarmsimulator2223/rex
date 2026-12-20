-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Utility.GetStyleTokens
-- Decompile time: 0.71 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local UIBlox = require(CorePackages.Packages.UIBlox)
local Tokens = UIBlox.App.Style.Tokens
local Constants = UIBlox.App.Style.Constants
local DeviceType = Constants.DeviceType
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)

return function(a1, a2) -- Line: 11; upvalues: TenFootInterface (val), DeviceType (val), Tokens (val), Constants (val)
    return Tokens.getFoundationTokens(if not TenFootInterface:IsEnabled() then a1 or DeviceType.DefaultDeviceType else DeviceType.Console, a2 or Constants.DefaultThemeName)
end