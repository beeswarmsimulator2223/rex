-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.getVirtualResolutionScale
-- Decompile time: 17.32 ms

local Parent = script:FindFirstAncestor("Responsive").Parent
local isTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface
local GetFFlagApplyResolutionScale = require(Parent.SharedFlags).GetFFlagApplyResolutionScale

function getVirtualResolutionScale()
    -- Line: 7
    -- upvalues: GetFFlagApplyResolutionScale (val), isTenFootInterface (val)
    if not GetFFlagApplyResolutionScale() then
        return nil
    end

    if isTenFootInterface() then
        return 1.5
    end

    return 1
end

return getVirtualResolutionScale