-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.getPlatformConfig
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local u10 = {
    [DeviceType.Desktop] = {
        startingOffsetPosition = 500,
        thumbnailHeight = 200,
        dualPanelBreakpoint = 1280,
        headerBarBackgroundHeight = 80,
        sideMargin = 48,
    },
}
u10[DeviceType.Tablet] = {
    startingOffsetPosition = 200,
    thumbnailHeight = 150,
    dualPanelBreakpoint = (1 / 0),
    headerBarBackgroundHeight = 80,
    sideMargin = 48,
}
u10[DeviceType.Phone] = {
    startingOffsetPosition = 250,
    thumbnailHeight = 100,
    dualPanelBreakpoint = (1 / 0),
    headerBarBackgroundHeight = 24,
    sideMargin = 24,
}
u10[DeviceType.Console] = {
    startingOffsetPosition = 500,
    thumbnailHeight = 200,
    dualPanelBreakpoint = 1280,
    headerBarBackgroundHeight = 80,
    sideMargin = 48,
}
u10[DeviceType.VR] = {
    startingOffsetPosition = 500,
    thumbnailHeight = 200,
    dualPanelBreakpoint = 1280,
    headerBarBackgroundHeight = 80,
    sideMargin = 48,
}

return function(a1) -- Line: 60; upvalues: u10 (val), DeviceType (val)
    local v1 = u10[a1]

    if v1 == nil then
        return u10[DeviceType.Desktop]
    end

    return v1
end