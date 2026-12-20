-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DeviceOrientationRodux.DeviceOrientationRodux.Actions.SetDeviceOrientation
-- Decompile time: 0.58 ms

return require((script:FindFirstAncestor("DeviceOrientationRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {deviceOrientation = a1}
    end
)