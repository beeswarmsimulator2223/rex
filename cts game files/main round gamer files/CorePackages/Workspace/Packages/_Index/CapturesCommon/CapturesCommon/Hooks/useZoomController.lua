-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Hooks.useZoomController
-- Decompile time: 6.55 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local ReactUtils = require(Parent.ReactUtils)
local isPointWithinBounds = require(Parent_2.Utils.isPointWithinBounds)
local useMotor = ReactOtter.useMotor
local useCallback = React.useCallback
local useEffect = React.useEffect
local useEventConnection = ReactUtils.useEventConnection
local useRef = React.useRef
local useState = React.useState
local u28 = {dampingRatio = 1, frequency = 4}

return function(a1)
    -- Line: 28
    -- upvalues: useState (val), useRef (val), useCallback (val), useMotor (val), useEffect (val), ReactOtter (val)
    -- upvalues: u28 (val), isPointWithinBounds (val), useEventConnection (val), UserInputService (val)
    -- types: a1: boolean
    local u3, u4 = useState(false)
    local u7 = useRef(nil)
    local u10 = useRef(nil)
    local u13 = useRef(nil)
    local u21 = useMotor(
        {
            scale = 1,
            xAnchor = 0.5,
            yAnchor = 0.5,
            xPos = 0.5,
            yPos = 0.5,
        },
        (useCallback(
            function(a1) -- Line: 35; upvalues: u7 (val)
                if not u7.current then
                    return
                end

                u7.current.AnchorPoint = Vector2.new(a1.xAnchor, a1.yAnchor)
                u7.current.Position = UDim2.fromScale(a1.xPos, a1.yPos)
                u7.current.Size = UDim2.fromScale(a1.scale, a1.scale)
            end,
            {}
        ))
    )
    local v1 = {a1}

    useEffect(
        function() -- Line: 53; upvalues: u7 (val), a1 (val), u10 (val), u13 (val)
            if not u7.current then
                return
            end

            if a1 then
                u10.current = u7.current.AbsolutePosition
                u13.current = u7.current.AbsoluteSize

                return
            end

            u10.current = nil
            u13.current = nil
            u7.current.AnchorPoint = Vector2.new(0.5, 0.5)
            u7.current.Position = UDim2.fromScale(0.5, 0.5)
            u7.current.Size = UDim2.fromScale(1, 1)
        end,
        v1
    )

    v1 = {a1, u3, u21}
    useEventConnection(
        UserInputService.TouchPinch,
        (useCallback(
            function(a1_2, a2, a3, a4, a5)
                -- Line: 71
                -- upvalues: a1 (val), u7 (val), u3 (val), u21 (val), ReactOtter (upval), u28 (upval), u10 (val)
                -- upvalues: u13 (val), u4 (val), isPointWithinBounds (upval)
                -- types: a1_2: table
                if a1 and u7.current then
                    local v1, v2, v3, v4, v5

                    if a4 == Enum.UserInputState.End and u3 then
                        u21({
                            scale = ReactOtter.spring(1, u28),
                            xPos = ReactOtter.spring(u7.current.AnchorPoint.X, u28),
                            yPos = ReactOtter.spring(u7.current.AnchorPoint.Y, u28),
                        })

                        u10.current = nil
                        u13.current = nil

                        u4(false)

                        return
                    end

                    if #a1_2 < 2 then
                        u21({
                            scale = ReactOtter.spring(1, u28),
                            xPos = ReactOtter.spring(u7.current.AnchorPoint.X, u28),
                            yPos = ReactOtter.spring(u7.current.AnchorPoint.Y, u28),
                        })

                        u10.current = nil
                        u13.current = nil

                        u4(false)

                        return
                    end

                    if a4 ~= Enum.UserInputState.Begin then
                        if not u3 then
                            return
                        end

                        if u10.current and u13.current then
                            v1 = math.clamp(a2, 0.5, 3)
                            v2 = u10.current + u13.current / 2
                            v3 = (a1_2[1] + a1_2[2]) / 2 - v2
                            v4 = v3.X / u13.current.X + 0.5
                            v5 = v3.Y / u13.current.Y + 0.5

                            u21({
                                scale = ReactOtter.instant(v1),
                                xPos = ReactOtter.instant(v4),
                                yPos = ReactOtter.instant(v5),
                            })

                            return
                        end

                        return
                    end

                    v1 = a1_2[1]
                    v2 = a1_2[2]
                    local AbsolutePosition = u7.current.AbsolutePosition
                    local AbsoluteSize = u7.current.AbsoluteSize

                    if isPointWithinBounds(v1, AbsolutePosition, AbsoluteSize)
                        and isPointWithinBounds(v2, AbsolutePosition, AbsoluteSize) then
                        u10.current = AbsolutePosition
                        u13.current = AbsoluteSize
                        v5 = AbsolutePosition + AbsoluteSize / 2
                        local v6 = (v1 + v2) / 2 - v5
                        local v7 = v6.X / AbsoluteSize.X + 0.5
                        local v8 = v6.Y / AbsoluteSize.Y + 0.5

                        u21({
                            xAnchor = ReactOtter.instant(v7),
                            yAnchor = ReactOtter.instant(v8),
                            xPos = ReactOtter.instant(v7),
                            yPos = ReactOtter.instant(v8),
                        })

                        u4(true)

                        if not u3 then
                            return
                        end

                        if u10.current and u13.current then
                            v1 = math.clamp(a2, 0.5, 3)
                            v2 = u10.current + u13.current / 2
                            v3 = (a1_2[1] + a1_2[2]) / 2 - v2
                            v4 = v3.X / u13.current.X + 0.5
                            v5 = v3.Y / u13.current.Y + 0.5

                            u21({
                                scale = ReactOtter.instant(v1),
                                xPos = ReactOtter.instant(v4),
                                yPos = ReactOtter.instant(v5),
                            })
                        end
                    end
                end
            end,
            v1
        ))
    )

    return u3, u7
end