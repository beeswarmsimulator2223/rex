-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useTrimDragController
-- Decompile time: 10.58 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local useBinding = React.useBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local validateRefs = require(MomentsCreation.Utils.validateRefs)
local DragHandle = require(MomentsCreation.Enums.DragHandle)

require(Parent.MomentsTypes)

local function initialFraction(a1, a2, a3) -- Line: 38; types: a1: number?, a2: number, a3: number
    if a1 ~= nil and a2 > 0 then
        return a1 / a2
    end

    return a3
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 45
    -- upvalues: useRef (val), useBinding (val), useCallback (val), validateRefs (val), DragHandle (val)
    -- upvalues: useEffect (val)
    -- types: a1: boolean, a2: function, a3: function, a4: function, a5: function, a7: number, a8: function?
    local v1 = useRef(nil)
    local u13 = useRef(nil)
    local u16 = useRef(nil)
    local u19 = useRef(nil)
    local u22 = useRef(nil)
    local u25 = useRef(nil)
    local startTime = if not a6 then nil else a6.startTime
    local u38, u39 = useBinding(if startTime == nil then 0 else if not (a7 > 0) then 0 else startTime / a7)
    local endTime = if not a6 then nil else a6.endTime
    local u57, u58 = useBinding(if endTime == nil then 1 else if not (a7 > 0) then 1 else endTime / a7)
    local u61 = useRef(nil)
    local u64 = useRef(nil)
    local u67 = useRef(nil)
    local u70 = useRef(nil)
    local u75 = if not (a7 > 0) then 0 else 1 / a7
    local v2 = {a3}
    local u100 = useCallback(
        function()
            -- Line: 78
            -- upvalues: validateRefs (upval), u13 (val), u70 (val), DragHandle (upval), u61 (val), u38 (val), a3 (val)
            if validateRefs({u13}) and not u70.current then
                u70.current = DragHandle.LeftHandle
                u61.current = u38:getValue()

                a3(DragHandle.LeftHandle)
            end
        end,
        v2
    )
    local v3 = {u75, a8}
    local u119 = useCallback(
        function()
            -- Line: 87
            -- upvalues: validateRefs (upval), u61 (val), u13 (val), u57 (val), u75 (val), u39 (val), a8 (val)
            -- upvalues: DragHandle (upval)
            if not validateRefs({u61, u13}) then
                return
            end

            local v1 = math.clamp(u61.current + u13.current.DragUDim2.X.Scale, 0, (u57:getValue()) - u75)
            u39(v1)

            if a8 then
                a8(DragHandle.LeftHandle, v1, u57:getValue())
            end
        end,
        v3
    )
    local v4 = {a2, a4, a7}
    local u141 = useCallback(
        function()
            -- Line: 102
            -- upvalues: u70 (val), DragHandle (upval), a4 (val), u38 (val), a7 (val), u61 (val), a2 (val)
            if u70.current ~= DragHandle.LeftHandle then
                return
            end

            a4((u38:getValue()) * a7, nil)

            u70.current = nil
            u61.current = nil

            a2()
        end,
        v4
    )
    local v5 = {a3}
    local u154 = useCallback(
        function()
            -- Line: 112
            -- upvalues: validateRefs (upval), u16 (val), u70 (val), DragHandle (upval), u64 (val), u57 (val), a3 (val)
            if validateRefs({u16}) and not u70.current then
                u70.current = DragHandle.RightHandle
                u64.current = u57:getValue()

                a3(DragHandle.RightHandle)
            end
        end,
        v5
    )
    local v6 = {u75, a8}
    local u161 = useCallback(
        function()
            -- Line: 121
            -- upvalues: validateRefs (upval), u64 (val), u16 (val), u38 (val), u75 (val), u58 (val), a8 (val)
            -- upvalues: DragHandle (upval)
            if not validateRefs({u64, u16}) then
                return
            end

            local v1 = math.clamp(u64.current + u16.current.DragUDim2.X.Scale, (u38:getValue()) + u75, 1)
            u58(v1)

            if a8 then
                a8(DragHandle.RightHandle, u38:getValue(), v1)
            end
        end,
        v6
    )
    local v7 = {a2, a4, a7}
    local u168 = useCallback(
        function()
            -- Line: 135
            -- upvalues: u70 (val), DragHandle (upval), a4 (val), u57 (val), a7 (val), u64 (val), a2 (val)
            if u70.current ~= DragHandle.RightHandle then
                return
            end

            a4(nil, (u57:getValue()) * a7)

            u70.current = nil
            u64.current = nil

            a2()
        end,
        v7
    )
    local v8 = {a3}
    local u188 = useCallback(
        function()
            -- Line: 145
            -- upvalues: validateRefs (upval), u25 (val), u22 (val), u70 (val), DragHandle (upval), u67 (val), a3 (val)
            if validateRefs({u25, u22}) and not u70.current then
                u70.current = DragHandle.Scrubber
                u67.current = u22.current.Position.X.Scale

                a3(DragHandle.Scrubber)
            end
        end,
        v8
    )
    local v9 = {a5}
    local u200 = useCallback(
        function() -- Line: 154; upvalues: validateRefs (upval), u67 (val), u25 (val), a5 (val)
            if not validateRefs({u67, u25}) then
                return
            end

            a5((math.clamp(u67.current + u25.current.DragUDim2.X.Scale, 0, 1)))
        end,
        v9
    )
    local v10 = {a2}
    local u205 = useCallback(
        function() -- Line: 164; upvalues: u70 (val), DragHandle (upval), u67 (val), a2 (val)
            if u70.current ~= DragHandle.Scrubber then
                return
            end

            u70.current = nil
            u67.current = nil

            a2()
        end,
        v10
    )
    local v11 = {a3}
    local u217 = useCallback(
        function()
            -- Line: 173
            -- upvalues: validateRefs (upval), u19 (val), u70 (val), DragHandle (upval), u61 (val), u38 (val), u64 (val)
            -- upvalues: u57 (val), a3 (val)
            if validateRefs({u19}) and not u70.current then
                u70.current = DragHandle.Segment
                u61.current = u38:getValue()
                u64.current = u57:getValue()

                a3(DragHandle.Segment)
            end
        end,
        v11
    )
    local v12 = {a4, a7}
    local u223 = useCallback(
        function()
            -- Line: 183
            -- upvalues: validateRefs (upval), u19 (val), u61 (val), u13 (val), u64 (val), u16 (val), u39 (val)
            -- upvalues: u58 (val), a4 (val), a7 (val)
            if not validateRefs({u19, u61, u13, u64, u16}) then
                return
            end

            local Scale = u19.current.DragUDim2.X.Scale
            local current = u61.current
            local current_2 = u64.current

            if current <= 0 and current_2 >= 1 then
                return
            end

            local v1 = math.clamp(Scale, -current, 1 - current_2)
            local v2 = current + v1
            local v3 = current_2 + v1

            u39(v2)
            u58(v3)
            a4(v2 * a7, v3 * a7)
        end,
        v12
    )
    local v13 = {a2}
    local u228 = useCallback(
        function() -- Line: 214; upvalues: u70 (val), DragHandle (upval), u61 (val), u64 (val), a2 (val)
            if u70.current ~= DragHandle.Segment then
                return
            end

            u70.current = nil
            u61.current = nil
            u64.current = nil

            a2()
        end,
        v13
    )
    local v14 = {
        a1,
        u100,
        u119,
        u141,
        u154,
        u161,
        u168,
        u188,
        u200,
        u205,
        u217,
        u223,
        u228,
    }

    useEffect(
        function()
            -- Line: 225
            -- upvalues: a1 (val), u13 (val), u100 (val), u119 (val), u141 (val), u16 (val), u154 (val), u161 (val)
            -- upvalues: u168 (val), u25 (val), u188 (val), u200 (val), u205 (val), u19 (val), u217 (val), u223 (val)
            -- upvalues: u228 (val)
            if not a1 then
                return
            end

            local u1 = {}

            if u13.current then
                table.insert(u1, (u13.current.DragStart:Connect(u100)))
                table.insert(u1, (u13.current.DragContinue:Connect(u119)))
                table.insert(u1, (u13.current.DragEnd:Connect(u141)))
            end

            if u16.current then
                table.insert(u1, (u16.current.DragStart:Connect(u154)))
                table.insert(u1, (u16.current.DragContinue:Connect(u161)))
                table.insert(u1, (u16.current.DragEnd:Connect(u168)))
            end

            if u25.current then
                table.insert(u1, (u25.current.DragStart:Connect(u188)))
                table.insert(u1, (u25.current.DragContinue:Connect(u200)))
                table.insert(u1, (u25.current.DragEnd:Connect(u205)))
            end

            if u19.current then
                table.insert(u1, (u19.current.DragStart:Connect(u217)))
                table.insert(u1, (u19.current.DragContinue:Connect(u223)))
                table.insert(u1, (u19.current.DragEnd:Connect(u228)))
            end

            return function() -- Line: 256; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        v14
    )

    return {
        dragContainerRef = v1,
        leftHandleRef = u13,
        rightHandleRef = u16,
        scrubberDisplayRef = u22,
        scrubberRef = u25,
        segmentRef = u19,
        leftHandlePosition = u38,
        rightHandlePosition = u57,
    }
end