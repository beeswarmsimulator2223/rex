-- Script path: game:GetService("CorePackages").Packages._Index.ReactSceneUnderstanding.ReactSceneUnderstanding.useCameraState
-- Decompile time: 2.87 ms

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local UserInputService = game:GetService("UserInputService")
local ReactUtils = require(ReactSceneUnderstanding.Parent.ReactUtils)
local React = require(ReactSceneUnderstanding.Parent.React)
local enums = require(ReactSceneUnderstanding.enums)
local useCurrentCamera = require(ReactSceneUnderstanding.useCurrentCamera)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local useEventConnection = ReactUtils.useEventConnection

return function(a1)
    -- Line: 20
    -- upvalues: useCurrentCamera (val), useState (val), enums (val), useRef (val), useCallback (val)
    -- upvalues: useEventConnection (val), UserInputService (val), useEffect (val)
    -- types: a1: userdata?
    local v1 = useCurrentCamera()
    local v2, u8 = useState(enums.CameraState.Idle)
    local u11 = useRef(nil)
    local u12 = a1 or v1
    local u16 = useCallback(
        function() -- Line: 27; upvalues: u8 (val), enums (upval), u11 (val)
            u8(function(a1) -- Line: 28; upvalues: enums (upval)
                if a1 ~= enums.CameraState.Moving then
                    return enums.CameraState.Moving
                end

                return a1
            end)

            if u11.current then
                task.cancel(u11.current)
            end

            u11.current = task.delay(
                0.2,
                function() -- Line: 36; upvalues: u8 (upval), enums (upval)
                    u8(enums.CameraState.Idle)
                end
            )
        end,
        {}
    )
    local v3 = {u16}

    useEventConnection(
        UserInputService.InputChanged,
        function(a1) -- Line: 41; upvalues: u16 (val); types: a1: userdata
            if a1.UserInputType == Enum.UserInputType.MouseWheel then
                u16()
            end
        end,
        v3
    )

    local v4 = {u12, u16}
    useEffect(
        function() -- Line: 47; upvalues: u12 (val), u16 (val)
            local u8 = (u12:GetPropertyChangedSignal("CFrame")):Connect(u16)
            return function() -- Line: 50; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        v4
    )

    return v2
end