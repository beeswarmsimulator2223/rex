-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.profileQRCodeApi
-- Decompile time: 0.39 ms

return {
    ["jest.config"] = script.Parent["jest.config"],
    FFlagProfileQRCodeGamepadBackFix = require(script.Parent.Flags.FFlagProfileQRCodeGamepadBackFix),
    installReducer = require(script.Parent.Rodux).installReducer,
    ProfileQRCodeEntryPoint = require(script.Parent.Components.ProfileQRCodeEntryPoint),
    RoduxKey = require(script.Parent.Common.Constants).RODUX_KEY,
    TitleKey = require(script.Parent.Common.TextKeys).Title,
}