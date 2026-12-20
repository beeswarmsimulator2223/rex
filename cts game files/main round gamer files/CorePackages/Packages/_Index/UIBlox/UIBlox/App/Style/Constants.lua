-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Constants
-- Decompile time: 0.78 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local EnablePreferredTextSizeSetting = require(Parent_4.UIBlox.Core.Utility.GetEngineFeatureSafe)("EnablePreferredTextSizeSetting")
local v1 = {
    ThemeName = {Dark = "Dark", Light = "Light"},
    FontName = {Gotham = "Gotham", Classic = "Classic"},
    ComicNeueFontFamily = "rbxassetid://127896232205472",
    DeviceType = {
        Desktop = "Desktop",
        Tablet = "Tablet",
        Phone = "Phone",
        Console = "Console",
        VR = "VR",
        Unknown = "Unknown",
    },
    Layout = {ActionBar = {PositionOffset = 24}},
}
v1.DefaultThemeName = v1.ThemeName.Light
v1.DefaultFontName = v1.FontName.Gotham
v1.DefaultDeviceType = v1.DeviceType.Desktop
v1.DefaultSettings = {
    preferredTransparency = 1,
    reducedMotion = false,
    scale = 1,
    preferredTextSize = if not EnablePreferredTextSizeSetting then nil else Enum.PreferredTextSize.Medium,
}

return v1