-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.useBuildChatCarouselDrag
-- Decompile time: 10.52 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)

local function isPointerPress(a1) -- Line: 17; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function createDragTracker() -- Line: 37
    local u0 = nil
    local u1 = 0
    local u2 = 0
    local u3 = 0
    local u4 = 0
    local u5 = 0

    return {
        begin = function(a1, a2)
            -- Line: 45
            -- upvalues: u0 (ref), u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref)
            -- types: a1: number, a2: number
            u0 = a1
            u1 = a1
            u2 = a2
            u3 = a1
            u4 = a2
            u5 = 0
        end,
        move = function(a1, a2)
            -- Line: 54
            -- upvalues: u0 (ref), u4 (ref), u5 (ref), u3 (ref), u1 (ref), u2 (ref)
            -- types: a1: number, a2: number
            local v1 = u0

            if v1 == nil then
                return 0
            end

            local v2 = a2 - u4

            if v2 >= 0.004166666666666667 then
                u5 = (a1 - u3) / v2
                u3 = a1
                u4 = a2
            end

            u1 = a1
            u2 = a2

            return a1 - v1
        end,
        finish = function(a1) -- Line: 70; upvalues: u0 (ref), u2 (ref), u5 (ref), u1 (ref); types: a1: number
            local v1 = u0
            u0 = nil

            if v1 == nil then
                return 0, 0
            end

            local v2 = if not (0.1 < a1 - u2) then u5 else 0

            return u1 - v1, v2
        end,
        isActive = function() -- Line: 80; upvalues: u0 (ref)
            return u0 ~= nil
        end,
    }
end

return function(a1, a2, a3)
    -- Line: 94
    -- upvalues: UserInputService (val), React (val), createDragTracker (val)
    -- types: a1: table, a3: function?
    local u4 = a2

    if not u4 then
        u4 = UserInputService
    end

    local clock = a3

    if not clock then
        clock = os.clock
    end

    local u12 = React.useMemo(
        createDragTracker,
        {}
    )
    local u16 = React.useRef(nil)
    local u20 = React.useRef(0)
    local u24 = React.useRef(0)
    local u28 = React.useRef(nil)
    local u34 = React.useRef(a1)
    u34.current = a1
    local v1 = {u12, u4, clock}

    React.useEffect(
        function()
            -- Line: 109
            -- upvalues: u12 (val), u16 (val), clock (val), u34 (val), u4 (val), u28 (val), u20 (val), u24 (val)
            local u6 = u4.InputChanged:Connect(function(a1)
                -- Line: 119
                -- upvalues: u16 (upval), u4 (upval), u12 (upval), clock (upval), u34 (upval), u28 (upval), u20 (upval)
                -- upvalues: u24 (upval)
                -- types: a1: userdata
                local v1, v2
                local current = u16.current

                if current == nil then
                    return
                end

                local v3 = false

                if current.UserInputType == Enum.UserInputType.MouseButton1 then
                    v3 = a1.UserInputType == Enum.UserInputType.MouseMovement
                end

                if not v3 and a1 ~= current then
                    return
                end

                if v3 then
                    v1 = u4

                    if not v1:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                        if not u12.isActive() then
                            return
                        end

                        u16.current = nil
                        v1, v2 = u12.finish(clock())

                        u34.current.onDragEnded(v1, v2)

                        return
                    end
                end

                if u28.current == false then
                    return
                end

                if u28.current ~= nil then
                    u34.current.onDragChanged(u12.move(a1.Position.X, clock()))
                    return
                end

                v1 = math.abs(a1.Position.X - u20.current)
                v2 = math.abs(a1.Position.Y - u24.current)

                if not ((math.max(v1, v2)) < 8) and v1 ~= v2 then
                    u28.current = v2 < v1

                    if not u28.current then
                        return
                    end

                    u34.current.onDragChanged(u12.move(a1.Position.X, clock()))
                end
            end)
            local u12_2 = u4.InputEnded:Connect(function(a1)
                -- Line: 151
                -- upvalues: u16 (upval), u12 (upval), clock (upval), u34 (upval)
                -- types: a1: userdata
                local current = u16.current

                if current == nil then
                    return
                end

                local v1 = false

                if current.UserInputType == Enum.UserInputType.MouseButton1 then
                    v1 = a1.UserInputType == Enum.UserInputType.MouseButton1
                end

                if a1 ~= current and not v1 then
                    return
                end

                if not u12.isActive() then
                    return
                end

                u16.current = nil
                local v2, v3 = u12.finish(clock())

                u34.current.onDragEnded(v2, v3)
            end)
            local u18 = u4.WindowFocusReleased:Connect(function()
                -- Line: 110
                -- upvalues: u12 (upval), u16 (upval), clock (upval), u34 (upval)
                if not u12.isActive() then
                    return
                end

                u16.current = nil
                local v1, v2 = u12.finish(clock())

                u34.current.onDragEnded(v1, v2)
            end)

            return function()
                -- Line: 164
                -- upvalues: u6 (val), u12_2 (val), u18 (val), u16 (upval), u12 (upval), clock (upval)
                u6:Disconnect()
                u12_2:Disconnect()
                u18:Disconnect()

                u16.current = nil
                u12.finish(clock())
            end
        end,
        v1
    )

    return React.useCallback(
        function(a1, a2)
            -- Line: 173
            -- upvalues: u16 (val), u12 (val), clock (val), u34 (val), u20 (val), u24 (val), u28 (val)
            -- types: a1: userdata, a2: userdata
            local v1 = true

            if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a2.UserInputType == Enum.UserInputType.Touch
            end

            if not v1 then
                return
            end

            if u16.current ~= nil then
                local v2
                v1, v2 = u12.finish(clock())
                u16.current = nil

                u34.current.onDragEnded(v1, v2)
            end

            u16.current = a2
            u20.current = a2.Position.X
            u24.current = a2.Position.Y
            u28.current = nil

            u12.begin(a2.Position.X, clock())
            u34.current.onDragStarted()
        end,
        {u12, clock}
    )
end