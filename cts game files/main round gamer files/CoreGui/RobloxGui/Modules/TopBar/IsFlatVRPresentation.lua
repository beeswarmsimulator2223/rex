-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.IsFlatVRPresentation
-- Decompile time: 0.50 ms

return function(a1) -- Line: 5; types: a1: userdata?
    local VRSessionActive = false

    if a1 ~= nil then
        VRSessionActive = a1.VRSessionActive and not a1.VREnabled
    end

    return VRSessionActive
end