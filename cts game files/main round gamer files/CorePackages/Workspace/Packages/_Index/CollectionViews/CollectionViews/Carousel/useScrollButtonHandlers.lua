-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.useScrollButtonHandlers
-- Decompile time: 7.33 ms

local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local FFlagFixCarouselScrollButtonPosition = (require(Parent.SharedFlags)).FFlagFixCarouselScrollButtonPosition

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 10
    -- upvalues: ArgCheck (val), React (val), FFlagFixCarouselScrollButtonPosition (val), UserGameSettings (val)
    -- upvalues: TweenService (val)
    -- types: a1: table, a2: number, a3: boolean, a4: number, a6: number, a7: number?
    ArgCheck.assert(a4 >= 1)
    ArgCheck.assert(a2 >= 0)

    local v1, u28 = React.useState(false)
    local v2, u35 = React.useState(a3)
    local u39 = React.useRef(0)
    local u46 = math.max(0, a2 - a4)
    local u50 = React.useRef(nil)
    local v3 = {u46, u39}
    local u57 = React.useCallback(
        function(a1) -- Line: 31; upvalues: u39 (val), u46 (val); types: a1: number?
            u39.current = math.max(0, (math.min(u46, a1)))
            return u39.current
        end,
        v3
    )
    local v4 = {a3, u46, u39}
    local u67 = React.useCallback(
        function()
            -- Line: 38
            -- upvalues: a3 (val), u28 (val), u35 (val), FFlagFixCarouselScrollButtonPosition (upval), a1 (val)
            -- upvalues: u39 (val), u46 (val)
            local v1

            if not a3 then
                u28(false)
                u35(false)

                return
            end

            local v2 = nil

            if FFlagFixCarouselScrollButtonPosition then
                v2 = false
                local current = a1.current

                if current ~= nil and 0 < current.AbsoluteWindowSize.X then
                    v1 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
                    local v3 = false

                    if v1 > 0 then
                        v3 = v1 <= current.CanvasPosition.X
                    end

                    v2 = v3
                end
            end

            u28(0 < u39.current)

            if not FFlagFixCarouselScrollButtonPosition then
                v1 = u39.current < u46
            else
                v1 = false

                if u39.current < u46 then
                    v1 = not v2
                end
            end

            u35(v1)
        end,
        v4
    )
    local v5 = {u67, a5, a6, u50, a7, a1}
    local u84 = React.useCallback(
        function(a1_2, a2)
            -- Line: 70
            -- upvalues: a1 (val), a5 (val), a6 (val), UserGameSettings (upval), u50 (val), TweenService (upval)
            -- upvalues: a7 (val), FFlagFixCarouselScrollButtonPosition (upval), u67 (val)
            -- types: a1_2: number, a2: boolean?
            local current = a1.current

            if current ~= nil then
                local v1 = Vector2.new(a1_2 * ((a5:getValue()).X + a6), current.CanvasPosition.Y)

                if a2 and not UserGameSettings.ReducedMotion then
                    if u50.current then
                        u50.current:Cancel()
                    end

                    local v2 = a7 or 0.75
                    local u39 = TweenService:Create(
                        current,
                        TweenInfo.new(v2, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut),
                        {CanvasPosition = v1}
                    )

                    if not FFlagFixCarouselScrollButtonPosition then
                        u50.current = u39:Play()
                        return
                    end

                    u50.current = u39
                    local u42 = nil
                    u42 = (u39.Completed:Connect(function()
                        -- Line: 93
                        -- upvalues: u42 (ref), u50 (upval), u39 (val), u67 (upval)
                        u42:Disconnect()

                        if u50.current ~= u39 then
                            return
                        end

                        u50.current = nil
                        u67()
                    end))

                    u39:Play()

                    return
                end

                current.CanvasPosition = v1
                u67()
            end
        end,
        v5
    )
    local v6 = {u84, u57, a4, u39}
    v4 = React.useCallback(
        function() -- Line: 122; upvalues: u57 (val), u39 (val), a4 (val), u84 (val)
            u84(u57(u39.current - a4), true)
        end,
        v6
    )
    local v7 = {u84, u57, a4, u39}
    v5 = React.useCallback(
        function() -- Line: 127; upvalues: u57 (val), u39 (val), a4 (val), u84 (val)
            u84(u57(u39.current + a4), true)
        end,
        v7
    )
    local v8 = {u57, u84, a3, if not FFlagFixCarouselScrollButtonPosition then nil else u67}

    React.useEffect(
        function() -- Line: 135; upvalues: u57 (val), u39 (val), a3 (val), u84 (val), u67 (val)
            u57(u39.current)

            if a3 then
                u84(u39.current)
            end

            u67()
        end,
        v8
    )

    v8 = {
        u84,
        u39,
        a1,
        a3,
        u57,
        if not FFlagFixCarouselScrollButtonPosition then nil else u67,
        if not FFlagFixCarouselScrollButtonPosition then nil else a5,
        if not FFlagFixCarouselScrollButtonPosition then nil else a6,
        if not FFlagFixCarouselScrollButtonPosition then nil else u50,
    }
    React.useEffect(
        function()
            -- Line: 152
            -- upvalues: a3 (val), a1 (val), u57 (val), u39 (val), u84 (val), u67 (val)
            -- upvalues: FFlagFixCarouselScrollButtonPosition (upval), u50 (val), a5 (val), a6 (val)
            if not a3 then
                return nil
            end

            local u2 = {}

            if a1.current ~= nil then
                local current = a1.current
                table.insert(
                    u2,
                    ((current:GetPropertyChangedSignal("CanvasSize")):Connect(function()
                        -- Line: 162
                        -- upvalues: u57 (upval), u39 (upval), u84 (upval), u67 (upval)
                        u57(u39.current)
                        u84(u39.current)
                        u67()
                    end))
                )

                table.insert(
                    u2,
                    ((current:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                        -- Line: 171
                        -- upvalues: FFlagFixCarouselScrollButtonPosition (upval), u50 (upval), a5 (upval), a6 (upval)
                        -- upvalues: u57 (upval), current (val), u39 (upval), u67 (upval)
                        if not FFlagFixCarouselScrollButtonPosition then
                            u57(u39.current)
                        elseif u50.current == nil then
                            local v1 = a5:getValue().X + a6
                            u57(if not (v1 > 0) then 0 else current.CanvasPosition.X / v1)
                        end

                        u67()
                    end))
                )
            end

            return function() -- Line: 187; upvalues: u2 (val)
                for i, j in u2 do
                    j:Disconnect()
                end
            end
        end,
        v8
    )

    return v4, v5, v1, v2
end