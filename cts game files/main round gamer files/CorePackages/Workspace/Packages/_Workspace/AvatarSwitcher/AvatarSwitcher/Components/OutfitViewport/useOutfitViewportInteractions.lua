-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitViewport.useOutfitViewportInteractions
-- Decompile time: 7.37 ms

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("AvatarSwitcher").Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

local function swipeDistanceToRotationAngle(a1) -- Line: 21; types: a1: vector
    return -a1.X * 1
end

return function(a1)
    -- Line: 30
    -- upvalues: React (val), ReactOtter (val), HttpService (val), RunService (val)
    -- types: a1: table
    local u4 = React.useRef(false)
    local u9 = React.useRef((Vector3.new()))
    local u13, u14 = ReactOtter.useAnimatedBinding(0)
    local u18 = React.useRef(0)
    local u22 = React.useRef(0)
    local u26 = React.useRef(nil)
    local v1, u32 = React.useBinding(CFrame.new())
    local useEffect = React.useEffect
    local v2 = {u14, a1.defaultCameraDistanceRef, u32}

    useEffect(
        function()
            -- Line: 39
            -- upvalues: HttpService (upval), u26 (val), RunService (upval), u4 (val), u14 (val), ReactOtter (upval)
            -- upvalues: u13 (val), u18 (val), u22 (val), a1 (val), u32 (val)
            local u0 = 0
            local u7 = "OutfitVewportSpin_" .. HttpService:GenerateGUID(false)
            local current = u26.current

            RunService:BindToRenderStep(
                u7,
                Enum.RenderPriority.Camera.Value + 1,
                function(a1_2)
                    -- Line: 45
                    -- upvalues: u4 (upval), u26 (upval), current (ref), u14 (upval), ReactOtter (upval), u0 (ref)
                    -- upvalues: u13 (upval), u18 (upval), u22 (upval), a1 (upval), u32 (upval)
                    -- types: a1_2: number
                    if not u4.current then
                        u0 = u0 + a1_2 * u13:getValue()
                    else
                        local v1 = if not u26.current then
                            Vector2.new(0, 0)
                        else
                            if not current then
                                Vector2.new(0, 0)
                            else
                                (u26.current - current) / a1_2
                        u14(ReactOtter.instant(-v1.X * 1))
                    end

                    current = u26.current
                    local v2 = CFrame.Angles(0, (math.rad(u0)) + math.rad(u18.current) + math.rad(u22.current), 0)
                    local current_4 = a1.defaultCameraDistanceRef.current

                    u32(CFrame.lookAt(v2.LookVector * current_4, Vector3.new(0, 0, 0), v2.UpVector))
                end
            )

            return function() -- Line: 68; upvalues: RunService (upval), u7 (val)
                RunService:UnbindFromRenderStep(u7)
            end
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {a1.onInteractionChanged, u14}
    local u47 = useCallback(
        function(a1_2)
            -- Line: 73
            -- upvalues: u18 (val), u9 (val), u4 (val), u26 (val), u22 (val), a1 (val), u14 (val), ReactOtter (upval)
            -- types: a1_2: vector
            u18.current = u18.current + -(a1_2 - u9.current).X * 1
            u4.current = false
            u26.current = nil
            u22.current = 0

            if a1.onInteractionChanged then
                a1.onInteractionChanged(false)
            end

            u14(
                (ReactOtter.spring(
                    0,
                    {frequency = 1}
                ))
            )
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.onInteractionChanged}
    local v4 = {u47}

    return {
        onInputBegan = useCallback_2(
            function(a1_2, a2) -- Line: 86; upvalues: u4 (val), u9 (val), u26 (val), a1 (val); types: a2: userdata
                local v1 = true

                if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a2.UserInputType == Enum.UserInputType.Touch
                end

                if v1 and not u4.current then
                    u4.current = true
                    u9.current = a2.Position
                    u26.current = a2.Position

                    if a1.onInteractionChanged then
                        a1.onInteractionChanged(true)
                    end
                end
            end,
            v3
        ),
        onInputChanged = React.useCallback(
            function(a1) -- Line: 100; upvalues: u4 (val), u22 (val), u9 (val), u26 (val); types: a1: userdata
                local v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                    v1 = a1.UserInputType == Enum.UserInputType.Touch
                end

                if u4.current and v1 then
                    u22.current = -(a1.Position - u9.current).X * 1
                    u26.current = a1.Position
                end
            end,
            {}
        ),
        onInputEnded = React.useCallback(
            function(a1) -- Line: 109; upvalues: u4 (val), u47 (val); types: a1: userdata
                local v1 = true

                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.Touch
                end

                if v1 and u4.current then
                    u47(a1.Position)
                end
            end,
            v4
        ),
        cameraCFrame = v1,
    }
end