-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.useVrOverlay
-- Decompile time: 2.62 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local CoreGui = game:GetService("CoreGui")
local React = require(Parent.React)
local useIsSpatial = (require(Parent.Responsive)).useIsSpatial

local function getSyncVrOverlayOrNil() -- Line: 10; upvalues: CoreGui (val)
    local VRCentralOverlay = CoreGui:FindFirstChild("VRCentralOverlay")

    if not VRCentralOverlay then
        return nil
    end

    return VRCentralOverlay:FindFirstChildWhichIsA("SurfaceGui")
end

return function() -- Line: 25; upvalues: useIsSpatial (val), React (val), getSyncVrOverlayOrNil (val), CoreGui (val)
    local u1 = useIsSpatial()
    local u5, u6 = React.useState(getSyncVrOverlayOrNil)
    local v1 = {u1, u5}

    React.useEffect(
        function() -- Line: 33; upvalues: u1 (val), u5 (val), CoreGui (upval), u6 (val)
            if not u1 then
                return function() -- Line: 35
                end
            end

            if u5 then
                return function() -- Line: 40
                end
            end

            local u6_2 = task.spawn(function() -- Line: 45; upvalues: CoreGui (upval), u6 (upval)
                local VRCentralOverlay = CoreGui:WaitForChild("VRCentralOverlay", 5)

                if not VRCentralOverlay then
                    return
                end

                local CentralOverlay_SurfaceGui = VRCentralOverlay:WaitForChild("CentralOverlay_SurfaceGui", 5)

                if CentralOverlay_SurfaceGui then
                    u6(CentralOverlay_SurfaceGui)
                end
            end)

            return function() -- Line: 56; upvalues: u6_2 (val)
                task.cancel(u6_2)
            end
        end,
        v1
    )

    if not u1 then
        return nil, false
    end

    return u5, true
end