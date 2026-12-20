-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useCurrentCamera
-- Decompile time: 1.55 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local React = require(ReactSceneUnderstanding.Parent.React)
local useState = React.useState
local useCallback = React.useCallback
local useEffect = React.useEffect
local Camera = Instance.new("Camera")

return function() -- Line: 11; upvalues: useState (val), useCallback (val), useEffect (val), Camera (val)
    local u2, u3 = useState(nil)
    local v1 = {u2}
    local u8 = useCallback(
        function() -- Line: 14; upvalues: u2 (val), u3 (val)
            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera and CurrentCamera ~= u2 then
                u3(CurrentCamera)
            end
        end,
        v1
    )
    local v2 = {u8}

    useEffect(
        function() -- Line: 21; upvalues: u8 (val)
            local u8_2 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(u8)
            return function() -- Line: 24; upvalues: u8_2 (val)
                u8_2:Disconnect()
            end
        end,
        v2
    )

    useEffect(
        u8,
        {}
    )

    if u2 then
        return u2
    end

    return Camera
end