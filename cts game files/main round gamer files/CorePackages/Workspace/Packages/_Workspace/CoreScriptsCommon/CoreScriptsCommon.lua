-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon
-- Decompile time: 0.67 ms

local ConnectionUtil = require(script.ConnectionUtil)
return {
    ["jest.config"] = script["jest.config"],
    AvatarUtil = require(script.AvatarUtil),
    ConnectionUtil = ConnectionUtil,
    Constants = require(script.Constants),
    Url = require(script.Url),
    SettingsUtility = require(script.SettingsUtility),
    SettingsShowSignal = require(script.SettingsUtility).CreateSignal(),
    MouseIconOverrideService = require(script.MouseIconOverrideService),
}