-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.Hooks.useHeadScale
-- Decompile time: 6.67 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Parent = VrSpatialUi.Parent
local React = require(Parent.React)
local UIManager = require(VrSpatialUi.UIManager)
local InExperienceUIVRIXP = (require(Parent.SharedExperimentDefinition)).InExperienceUIVRIXP

local function checkAndScalePart(a1, a2) -- Line: 7; upvalues: UIManager (val); types: a2: userdata
    local v1 = UIManager.getInstance():getAdditionalCameraScaleIfNeeded()

    if a1 and a1.current then
        a1.current.Size = Vector3.new(a2.X * v1, a2.Y * v1, a1.current.Size.Z)
    end
end

return function(a1, a2)
    -- Line: 15
    -- upvalues: React (val), UIManager (val), InExperienceUIVRIXP (val)
    -- types: a2: userdata
    local v1, u6 = React.useState(function() -- Line: 16; upvalues: UIManager (upval)
        return UIManager.getInstance():getAdditionalCameraScaleIfNeeded()
    end)
    local useEffect = React.useEffect
    local v2 = if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then {} else {a1, a2}

    useEffect(
        function() -- Line: 19; upvalues: InExperienceUIVRIXP (upval), a1 (val), a2 (val), UIManager (upval), u6 (val)
            if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then
                u6(UIManager.getInstance():getAdditionalCameraScaleIfNeeded())
            else
                local v1 = a1
                local v2 = a2
                local v3 = UIManager.getInstance():getAdditionalCameraScaleIfNeeded()

                if v1 and v1.current then
                    v1.current.Size = Vector3.new(v2.X * v3, v2.Y * v3, v1.current.Size.Z)
                end
            end

            local u40 = (workspace.CurrentCamera:GetPropertyChangedSignal("HeadScale")):Connect(function()
                -- Line: 26
                -- upvalues: InExperienceUIVRIXP (upval), a1 (upval), a2 (upval), UIManager (upval), u6 (upval)
                if not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then
                    u6(UIManager.getInstance():getAdditionalCameraScaleIfNeeded())
                    return
                end

                local v1 = a1
                local v2 = a2
                local v3 = UIManager.getInstance():getAdditionalCameraScaleIfNeeded()

                if v1 and v1.current then
                    v1.current.Size = Vector3.new(v2.X * v3, v2.Y * v3, v1.current.Size.Z)
                end
            end)

            return function() -- Line: 33; upvalues: u40 (val)
                u40:Disconnect()
            end
        end,
        v2
    )

    return v1, u6
end