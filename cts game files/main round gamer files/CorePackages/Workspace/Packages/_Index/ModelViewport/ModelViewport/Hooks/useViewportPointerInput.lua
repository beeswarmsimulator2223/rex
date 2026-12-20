-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ModelViewport.ModelViewport.Hooks.useViewportPointerInput
-- Decompile time: 14.39 ms

local ModelViewport = script:FindFirstAncestor("ModelViewport")
local Parent = ModelViewport.Parent
local React = require(Parent.React)
local Constants = require(ModelViewport.Constants)
local MouseDragKind = require(ModelViewport.Enums.MouseDragKind)

require(ModelViewport.Types)

local ViewportInputTypes = require(ModelViewport.ViewportInputTypes)
local ViewportUserInputSubscriptions = require(ModelViewport.ViewportUserInputSubscriptions)

return function(a1)
    -- Line: 35
    -- upvalues: React (val), ViewportInputTypes (val), MouseDragKind (val), ViewportUserInputSubscriptions (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u16 = React.useRef(false)
    local u20 = React.useRef(nil)
    local u24 = React.useRef(0)
    local u28 = React.useRef({})
    local u32 = React.useRef({})
    local u36 = React.useRef(nil)
    local u40 = React.useRef(false)
    local u44 = React.useRef(0)
    local u48 = React.useRef(Vector2.zero)
    local u52 = React.useRef(false)
    local u56 = React.useRef(false)
    local u61 = React.useCallback(
        function() -- Line: 60; upvalues: u52 (val), u4 (val)
            if u52.current then
                u52.current = false
                u4.current.onEnded()
            end
        end,
        {}
    )
    local u66 = React.useCallback(
        function(a1, a2) -- Line: 67; upvalues: u20 (val), u4 (val), u52 (val); types: a1: boolean, a2: userdata
            local current = u20.current
            u20.current = a2.Position

            if not current then
                return
            end

            local current_2 = u4.current
            local v1 = Vector2.new(a2.Position.X - current.X, a2.Position.Y - current.Y)

            if current_2.enabled and v1 ~= Vector2.zero then
                if not a1 then
                    if current_2.canRotate then
                        u52.current = true
                        current_2.onRotate(v1)
                    end

                    return
                end

                if not current_2.canPan then
                    return
                end

                u52.current = true
                current_2.onPan(v1)
            end
        end,
        {}
    )
    local u71 = React.useCallback(
        function() -- Line: 91; upvalues: u16 (val), u36 (val), u20 (val)
            u16.current = false
            u36.current = nil
            u20.current = nil
        end,
        {}
    )
    local v1 = {u61}
    local u77 = React.useCallback(
        function() -- Line: 97; upvalues: u8 (val), u12 (val), u20 (val), u61 (val)
            u8.current = nil
            u12.current = nil
            u20.current = nil

            u61()
        end,
        v1
    )
    local u82 = React.useCallback(
        function(a1) -- Line: 104; upvalues: u8 (val), u12 (val); types: a1: userdata
            local v1 = false

            if u8.current ~= nil then
                v1 = a1.UserInputType == u12.current
            end

            return v1
        end,
        {}
    )
    local v2 = {u66}
    local u88 = React.useCallback(
        function(a1)
            -- Line: 108
            -- upvalues: u8 (val), ViewportInputTypes (upval), u66 (val), MouseDragKind (upval), u16 (val), u24 (val)
            -- upvalues: u36 (val)
            -- types: a1: userdata
            local current = u8.current

            if current then
                if ViewportInputTypes.isMouseMovement(a1) then
                    u66(current == MouseDragKind.Pan, a1)
                end

                return
            end

            if u16.current and u24.current == 1 and a1 == u36.current then
                u66(false, a1)
            end
        end,
        v2
    )
    local v3 = {u88}

    React.useEffect(
        function() -- Line: 126; upvalues: ViewportUserInputSubscriptions (upval), u56 (val), u88 (val)
            local u3 = ViewportUserInputSubscriptions.connectInputChanged(function(a1)
                -- Line: 127
                -- upvalues: u56 (upval), u88 (upval)
                u56.current = true
                u88(a1)
            end)
            return function() -- Line: 132; upvalues: u3 (val)
                u3:Disconnect()
            end
        end,
        v3
    )

    v3 = {u77, u82, u71, u61}
    React.useEffect(
        function()
            -- Line: 137
            -- upvalues: ViewportUserInputSubscriptions (upval), u82 (val), u77 (val), u32 (val)
            -- upvalues: ViewportInputTypes (upval), u28 (val), u24 (val), u40 (val), u71 (val), u61 (val), u16 (val)
            -- upvalues: u36 (val), u20 (val)
            local u3 = ViewportUserInputSubscriptions.connectInputEnded(function(a1)
                -- Line: 138
                -- upvalues: u82 (upval), u77 (upval), u32 (upval), ViewportInputTypes (upval), u28 (upval), u24 (upval)
                -- upvalues: u40 (upval), u71 (upval), u61 (upval), u16 (upval), u36 (upval), u20 (upval)
                if u82(a1) then
                    u77()
                    return
                end

                if u32.current[a1] then
                    u32.current[a1] = nil
                    return
                end

                if ViewportInputTypes.isTouch(a1) and u28.current[a1] then
                    u28.current[a1] = nil
                    u24.current = math.max(0, u24.current - 1)

                    if u24.current == 0 then
                        u40.current = false
                        u71()
                        u61()

                        return
                    end

                    if 1 < u24.current then
                        u71()
                        return
                    end

                    local v1 = next(u28.current)

                    if v1 then
                        u16.current = true
                        u36.current = v1
                        u20.current = v1.Position
                    end
                end
            end)
            return function() -- Line: 170; upvalues: u3 (val)
                u3:Disconnect()
            end
        end,
        v3
    )

    v3 = {u77, u71, u61}
    React.useEffect(
        function()
            -- Line: 177
            -- upvalues: ViewportUserInputSubscriptions (upval), u77 (val), u24 (val), u28 (val), u32 (val), u40 (val)
            -- upvalues: u71 (val), u61 (val)
            local u3 = ViewportUserInputSubscriptions.connectWindowFocusReleased(function()
                -- Line: 178
                -- upvalues: u77 (upval), u24 (upval), u28 (upval), u32 (upval), u40 (upval), u71 (upval), u61 (upval)
                u77()

                u24.current = 0
                table.clear(u28.current)
                table.clear(u32.current)

                u40.current = false
                u71()
                u61()
            end)
            return function() -- Line: 188; upvalues: u3 (val)
                u3:Disconnect()
            end
        end,
        v3
    )

    v3 = {u71, u61}
    React.useEffect(
        function()
            -- Line: 195
            -- upvalues: u8 (val), u12 (val), u24 (val), u28 (val), u32 (val), u40 (val), u71 (val), u61 (val)
            return function()
                -- Line: 196
                -- upvalues: u8 (upval), u12 (upval), u24 (upval), u28 (upval), u32 (upval), u40 (upval), u71 (upval)
                -- upvalues: u61 (upval)
                u8.current = nil
                u12.current = nil
                u24.current = 0

                table.clear(u28.current)
                table.clear(u32.current)

                u40.current = false
                u71()
                u61()
            end
        end,
        v3
    )

    v3 = {u71}
    local u124 = React.useCallback(
        function(a1, a2)
            -- Line: 208
            -- upvalues: u4 (val), u8 (val), u24 (val), ViewportInputTypes (upval), MouseDragKind (upval), u12 (val)
            -- upvalues: u20 (val), u32 (val), u28 (val), u71 (val), u16 (val), u36 (val)
            -- types: a1: userdata, a2: userdata
            local current = u4.current

            if not current.enabled then
                return
            end

            local v1 = false

            if u8.current == nil then
                v1 = u24.current == 0
            end

            if ViewportInputTypes.isPrimaryPointer(a2) then
                if current.canRotate and v1 then
                    u8.current = MouseDragKind.Rotate
                    u12.current = a2.UserInputType
                    u20.current = a2.Position
                end

                return
            end

            if ViewportInputTypes.isPanPointer(a2) then
                if current.canPan and v1 then
                    u8.current = MouseDragKind.Pan
                    u12.current = a2.UserInputType
                    u20.current = a2.Position
                end

                return
            end

            if not ViewportInputTypes.isTouch(a2) then
                return
            end

            if u8.current then
                u32.current[a2] = true
                return
            end

            if not u32.current[a2] and not u28.current[a2] then
                u28.current[a2] = true
                u24.current = u24.current + 1

                if 1 < u24.current then
                    u71()
                    return
                end

                u16.current = true
                u36.current = a2
                u20.current = a2.Position
            end
        end,
        v3
    )
    local v4 = {u88, u61}
    local u131 = React.useCallback(
        function(a1, a2)
            -- Line: 270
            -- upvalues: ViewportInputTypes (upval), u88 (val), u4 (val), u52 (val), u8 (val), u24 (val), u61 (val)
            -- types: a1: userdata, a2: userdata
            if not ViewportInputTypes.isMouseWheel(a2) then
                u88(a2)
                return
            end

            local current = u4.current

            if current.enabled and current.canZoom then
                current.onZoom(a2.Position.Z)

                u52.current = true

                if u8.current == nil and u24.current == 0 then
                    u61()
                end
            end
        end,
        v4
    )
    local v5 = {u82, u77}
    local u138 = React.useCallback(
        function(a1, a2)
            -- Line: 291
            -- upvalues: u82 (val), u77 (val), u8 (val), u56 (val), ViewportInputTypes (upval)
            -- types: a1: userdata, a2: userdata
            if u82(a2) then
                u77()
                return
            end

            if u8.current and not u56.current and ViewportInputTypes.isMouseMovement(a2) then
                u77()
            end
        end,
        v5
    )
    local v6 = {u71}
    local u144 = React.useCallback(
        function(a1, a2, a3, a4, a5)
            -- Line: 306
            -- upvalues: u4 (val), u40 (val), u8 (val), u24 (val), u32 (val), u44 (val), u48 (val), u71 (val), u52 (val)
            -- upvalues: Constants (upval)
            -- types: a1: userdata, a2: table, a3: number, a4: number
            local current = u4.current

            if current.enabled and not (#a2 < 2) then
                local v1
                local Magnitude = (a2[1] - a2[2]).Magnitude
                local v2 = (a2[1] + a2[2]) / 2

                if a5 == Enum.UserInputState.Begin then
                    v1 = false

                    if u8.current == nil then
                        v1 = false

                        if 0 < u24.current then
                            v1 = next(u32.current) == nil
                        end
                    end

                    u40.current = v1

                    if not u40.current then
                        return
                    end

                    u44.current = Magnitude
                    u48.current = v2

                    u71()

                    return
                end

                if not u40.current then
                    return
                end

                local v3 = Magnitude - u44.current
                v1 = v2 - u48.current
                u44.current = Magnitude
                u48.current = v2

                if current.canZoom and v3 ~= 0 then
                    u52.current = true
                    current.onZoom(v3 / Constants.PinchPixelsPerZoomStep)
                end

                if current.canPan and v1 ~= Vector2.zero then
                    u52.current = true
                    current.onPan(v1)
                end
            end
        end,
        v6
    )

    return React.useMemo(
        function() -- Line: 358; upvalues: u124 (val), u131 (val), u138 (val), u144 (val)
            return {
                onInputBegan = u124,
                onInputChanged = u131,
                onInputEnded = u138,
                onTouchPinch = u144,
            }
        end,
        {u124, u131, u138, u144}
    )
end