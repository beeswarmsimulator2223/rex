-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations
-- Decompile time: 1.05 ms

local Settings = script:FindFirstAncestor("Settings")
local FFlagRefactorInExpSettingsInDevelopment = (require(Settings.Flags)).FFlagRefactorInExpSettingsInDevelopment
local Integrations = Settings.Integrations
local v1 = nil

if FFlagRefactorInExpSettingsInDevelopment then
    v1 = require(Integrations.Settings)
end

return {
    Settings = v1,
    Constants = require(Integrations.Constants),
    Utils = require(Integrations.Utils),
}