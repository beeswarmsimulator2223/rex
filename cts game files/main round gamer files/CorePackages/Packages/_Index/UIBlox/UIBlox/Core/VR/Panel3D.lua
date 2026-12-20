-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.VR.Panel3D
-- Decompile time: 4.75 ms

local RunService = game:GetService("RunService")
local Parent_3 = script.Parent
local Constants = require(Parent_3.Constants)
local usePanel3DRenderStep = require(Parent_3.usePanel3DRenderStep)
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Roact = require(Parent_2.Roact)
local Object = (require(Parent_2.LuauPolyfill)).Object
local CurvedSurfaceGuisEnabled = require(Parent.Core.Utility.GetEngineFeatureSafe)("CurvedSurfaceGuisEnabled")
local u34 = {
    lerp = false,
    tilt = 0,
    faceCamera = false,
    panelName = "PanelBase",
    alwaysOnTop = true,
    hidden = false,
    curvature = 1,
    zOffset = 0,
}
u34.partSize = Vector2.new(10, 10)
u34.virtualScreenSize = Vector2.new(10, 10)
u34.offset = CFrame.new(0, 0, 0)
u34.anchoring = Constants.AnchoringTypes.World
u34.movementUpdateEvent = RunService.RenderStepped
u34.vrService = game:GetService("VRService")
u34.parent = workspace

return function(a1)
    -- Line: 43
    -- upvalues: Object (val), u34 (val), React (val), usePanel3DRenderStep (val), Constants (val), Roact (val)
    -- upvalues: CurvedSurfaceGuisEnabled (val)
    local u6 = Object.assign(
        {},
        u34,
        a1
    )
    local partRef = u6.partRef or React.useRef(nil)
    local u15 = React.useRef(nil)
    local v1 = React.useRef(nil)

    usePanel3DRenderStep(u6, partRef)

    local useEffect = React.useEffect
    local v2 = {u15, u6.anchoring, u6.connectPanelManagerFunction}

    useEffect(
        function() -- Line: 51; upvalues: u6 (val), Constants (upval), u15 (val)
            if u6.anchoring ~= Constants.AnchoringTypes.PanelManaged then
                return function() -- Line: 53
                end
            end

            if u6.connectPanelManagerFunction == nil then
                return function() -- Line: 57
                end
            end

            if u15 ~= nil and u6.connectPanelManagerFunction then
                u6.connectPanelManagerFunction(u15)
                return function() -- Line: 63; upvalues: u6 (upval)
                    u6.connectPanelManagerFunction(nil)
                end
            end

            return function() -- Line: 68
            end
        end,
        v2
    )

    local createElement = React.createElement
    local v3 = {
        WorkspacePortal = React.createElement(
            Roact.Portal,
            {target = u6.parent},
            {
                GUIPart = if not u6.hidden then
                    React.createElement(
                        "Part",
                        {
                            Anchored = true,
                            Transparency = 1,
                            CanCollide = false,
                            CanTouch = false,
                            Name = u6.panelName .. "_Part",
                            ref = partRef,
                            CFrame = u6.offset * CFrame.Angles(math.rad(u6.tilt), 0, 0),
                            Size = Vector3.new(u6.partSize.X, u6.partSize.Y, 0.05),
                            Color = Color3.new(0, 0, 0),
                        }
                    )
                else
                    nil,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v4 = {
        Active = true,
        LightInfluence = 0,
        Name = u6.panelName .. "_SurfaceGui",
        ref = u15,
        Adornee = partRef,
        Enabled = not u6.hidden,
        CanvasSize = u6.virtualScreenSize,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        children = u6.children,
        AlwaysOnTop = u6.alwaysOnTop,
    }
    v4.Shape = if not CurvedSurfaceGuisEnabled then
        nil
    else
        if u6.curvature == 0 then nil else Enum.SurfaceGuiShape.CurvedHorizontally
    v4.HorizontalCurvature = if not CurvedSurfaceGuisEnabled then nil else u6.curvature
    v4.ZOffset = u6.zOffset
    v3.AppUI = createElement_4("SurfaceGui", v4)

    return createElement(
        "Folder",
        {Archivable = false, ref = v1},
        v3
    )
end