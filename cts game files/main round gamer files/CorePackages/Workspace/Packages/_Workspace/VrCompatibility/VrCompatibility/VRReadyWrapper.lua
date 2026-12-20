-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCompatibility.VrCompatibility.VRReadyWrapper
-- Decompile time: 6.44 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local SharedFlags = require(Parent.SharedFlags)
local Panel3D = UIBlox.Core.VR.Panel3D
local useIsFPSAtTarget = require(Parent.SplashScreenManager).useIsFPSAtTarget
local RoundedCornersFrame = require(script.Parent.RoundedCornersFrame)
local Object = (require(Parent.LuauPolyfill)).Object
local useIsSpatial = (require(Parent.Responsive)).useIsSpatial
local GetFFlagEnableVRWrapperTransparency = SharedFlags.GetFFlagEnableVRWrapperTransparency
local ROUNDED_CORNER_RADIUS = (require(script.Parent.Constants)).ROUNDED_CORNER_RADIUS

return function(a1)
    -- Line: 36
    -- upvalues: useIsFPSAtTarget (val), Object (val), useIsSpatial (val), Roact (val), RoundedCornersFrame (val)
    -- upvalues: ROUNDED_CORNER_RADIUS (val), GetFFlagEnableVRWrapperTransparency (val), React (val), Panel3D (val)
    -- types: a1: table
    local v1 = useIsFPSAtTarget()
    local assign = Object.assign
    local vrProps = a1.vrProps
    local v2 = {}
    local hidden = a1.vrProps.hidden or not v1
    v2.hidden = hidden
    local v3 = assign(
        {},
        vrProps,
        v2
    )

    if not useIsSpatial() then
        return React.createElement(a1.component, a1.props, a1[Roact.Children])
    end

    return React.createElement(
        Panel3D,
        v3,
        if not v3.roundedCornersFrameColor then
            a1[Roact.Children]
        else
            {
                RoundedFrame = Roact.createElement(
                    RoundedCornersFrame,
                    {
                        cornerRadius = ROUNDED_CORNER_RADIUS
                            / (384 / (v3.virtualScreenSize.X / v3.partSize.X)),
                        backgroundColor = v3.roundedCornersFrameColor,
                        backgroundTransparency = GetFFlagEnableVRWrapperTransparency() and v3.backgroundTransparency or 0,
                    },
                    a1[Roact.Children]
                ),
            }
    )
end