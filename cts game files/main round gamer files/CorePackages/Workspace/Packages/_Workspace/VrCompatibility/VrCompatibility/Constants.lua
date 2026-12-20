-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCompatibility.VrCompatibility.Constants
-- Decompile time: 2.05 ms

local Parent_2 = script.Parent.Parent
local SharedFlags = require(Parent_2.SharedFlags)
local GetFIntMaquettesAppPanelDistanceMultiplierPercentage = SharedFlags.GetFIntMaquettesAppPanelDistanceMultiplierPercentage
local v1 = if not SharedFlags.GetFFlagEnableVRChartsTab() then 0.8 else 1
local v2 = GetFIntMaquettesAppPanelDistanceMultiplierPercentage() / 100

return {
    MainScreenCurvature = 0,
    ToastPosition = Vector3.new(0, 3.299999952316284, -2.799999952316284),
    ToastCurvature = 50,
    DefaultCameraPosition = Vector3.new(0, 4.800000190734863, 0),
    ROUNDED_CORNER_RADIUS = 15,
    PositionLockedPanelName = "PositionLocked",
    MainScreenResolution = Vector2.new(1120, 900),
    MainScreenSize = Vector2.new(3.15, 2.7) * v2,
    MainScreenPosition = Vector3.new(0, 4.8, -4 * v2),
    AppSystemBarPosition = Vector3.new(-2.35 * v2 * 0.7 + -0.4, 4.8, -3.15 * v2 + -1.28),
    AppSystemBarSize = Vector2.new(0.495, v1 * 2.7) * v2,
    AppSystemBarResolution = Vector2.new(64, v1 * 360),
    CentralOverlayPosition = Vector3.new(0, 4.8, -3.5 * v2),
    ToastSize = Vector2.new(2.5, 1.5),
    ToastResolution = Vector2.new(650, 382),
    FTUX = {UniverseId = "4510252459", PlaceId = "12887241816"},
}