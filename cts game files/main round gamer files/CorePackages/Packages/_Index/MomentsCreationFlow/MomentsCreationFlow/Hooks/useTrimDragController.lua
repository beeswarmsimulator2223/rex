-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useTrimDragController
-- Decompile time: 12.08 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local validateRefs = require(MomentsCreationFlow.Utils.validateRefs)
local DragHandle = require(MomentsCreationFlow.Enums.DragHandle)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 20
    -- upvalues: useRef (val), useAnimatedBinding (val), useCallback (val), validateRefs (val), DragHandle (val)
    -- upvalues: MomentsCommon (val), ReactOtter (val), useEffect (val)
    -- types: a1: boolean, a2: function, a3: function, a4: function, a5: function, a7: number
    local v1 = useRef(nil)
    local u12 = useRef(nil)
    local u15 = useRef(nil)
    local u18 = useRef(nil)
    local u21 = useRef(nil)
    local u24 = useRef(nil)
    local u32, u33 = useAnimatedBinding(a6 and a6.startTime / a7 or 0)
    local u45, u46 = useAnimatedBinding(a6 and a6.endTime / a7 or 1)
    local u49 = useRef(nil)
    local u52 = useRef(nil)
    local u55 = useRef(nil)
    local u58 = useRef(nil)
    local v2 = {a3}
    local u73 = useCallback(
        function()
            -- Line: 47
            -- upvalues: validateRefs (upval), u12 (val), u58 (val), DragHandle (upval), u49 (val), u32 (val), a3 (val)
            if validateRefs({u12}) and not u58.current then
                assert(u12.current ~= nil, "Left handle ref is nil")

                u58.current = DragHandle.LeftHandle
                u49.current = u32:getValue()

                a3(DragHandle.LeftHandle)
            end
        end,
        v2
    )
    local v3 = {a7}
    local u82 = useCallback(
        function()
            -- Line: 58
            -- upvalues: validateRefs (upval), u49 (val), u12 (val), u45 (val), MomentsCommon (upval), a7 (val)
            -- upvalues: u33 (val), ReactOtter (upval)
            if not validateRefs({u49, u12}) then
                return
            end

            assert(u49.current ~= nil, "Left handle initial position ref is nil")
            assert(u12.current ~= nil, "Left handle ref is nil")

            local v1 = math.clamp(u49.current + u12.current.DragUDim2.X.Scale, 0, (u45:getValue()) - MomentsCommon.Constants.MinimumVideoLength / a7)
            u33(ReactOtter.instant(v1))
        end,
        v3
    )
    local v4 = {a2, a4, a7}
    local u97 = useCallback(
        function()
            -- Line: 75
            -- upvalues: u58 (val), DragHandle (upval), a4 (val), u32 (val), a7 (val), u49 (val), a2 (val)
            if u58.current ~= DragHandle.LeftHandle then
                return
            end

            a4((u32:getValue()) * a7, nil)

            u58.current = nil
            u49.current = nil

            a2()
        end,
        v4
    )
    local v5 = {a3}
    local u106 = useCallback(
        function()
            -- Line: 86
            -- upvalues: validateRefs (upval), u15 (val), u58 (val), DragHandle (upval), u52 (val), u45 (val), a3 (val)
            if validateRefs({u15}) and not u58.current then
                assert(u15.current ~= nil, "Right handle ref is nil")

                u58.current = DragHandle.RightHandle
                u52.current = u45:getValue()

                a3(DragHandle.RightHandle)
            end
        end,
        v5
    )
    local v6 = {a7}
    local u111 = useCallback(
        function()
            -- Line: 97
            -- upvalues: validateRefs (upval), u52 (val), u15 (val), u32 (val), MomentsCommon (upval), a7 (val)
            -- upvalues: u46 (val), ReactOtter (upval)
            if not validateRefs({u52, u15}) then
                return
            end

            assert(u15.current ~= nil, "Right handle ref is nil")

            local v1 = math.clamp(u52.current + u15.current.DragUDim2.X.Scale, (u32:getValue()) + MomentsCommon.Constants.MinimumVideoLength / a7, 1)
            u46(ReactOtter.instant(v1))
        end,
        v6
    )
    local v7 = {a2, a4, a7}
    local u118 = useCallback(
        function()
            -- Line: 113
            -- upvalues: u58 (val), DragHandle (upval), a4 (val), u45 (val), a7 (val), u52 (val), a2 (val)
            if u58.current ~= DragHandle.RightHandle then
                return
            end

            a4(nil, (u45:getValue()) * a7)

            u58.current = nil
            u52.current = nil

            a2()
        end,
        v7
    )
    local v8 = {a3}
    local u131 = useCallback(
        function()
            -- Line: 124
            -- upvalues: validateRefs (upval), u24 (val), u21 (val), u58 (val), DragHandle (upval), u55 (val), a3 (val)
            if validateRefs({u24, u21}) and not u58.current then
                assert(u24.current ~= nil, "Scrubber ref is nil")
                assert(u21.current ~= nil, "Scrubber display ref is nil")

                u58.current = DragHandle.Scrubber
                u55.current = u21.current.Position.X.Scale

                a3(DragHandle.Scrubber)
            end
        end,
        v8
    )
    local v9 = {a5}
    local u140 = useCallback(
        function() -- Line: 136; upvalues: validateRefs (upval), u55 (val), u24 (val), a5 (val)
            if not validateRefs({u55, u24}) then
                return
            end

            assert(u55.current ~= nil, "Scrubber initial position ref is nil")
            assert(u24.current ~= nil, "Scrubber ref is nil")
            a5((math.clamp(u55.current + u24.current.DragUDim2.X.Scale, 0, 1)))
        end,
        v9
    )
    local v10 = {a2}
    local u145 = useCallback(
        function() -- Line: 149; upvalues: u58 (val), DragHandle (upval), u55 (val), a2 (val)
            if u58.current ~= DragHandle.Scrubber then
                return
            end

            u58.current = nil
            u55.current = nil

            a2()
        end,
        v10
    )
    local v11 = {a3}
    local u154 = useCallback(
        function()
            -- Line: 159
            -- upvalues: validateRefs (upval), u18 (val), u58 (val), DragHandle (upval), u49 (val), u32 (val), u52 (val)
            -- upvalues: u45 (val), a3 (val)
            if validateRefs({u18}) and not u58.current then
                assert(u18.current ~= nil, "Selected outline ref is nil")

                u58.current = DragHandle.Segment
                u49.current = u32:getValue()
                u52.current = u45:getValue()

                a3(DragHandle.Segment)
            end
        end,
        v11
    )
    local v12 = {a4, a7}
    local u160 = useCallback(
        function()
            -- Line: 171
            -- upvalues: validateRefs (upval), u18 (val), u49 (val), u12 (val), u52 (val), u15 (val), u33 (val)
            -- upvalues: ReactOtter (upval), u46 (val), a4 (val), a7 (val)
            if not validateRefs({u18, u49, u12, u52, u15}) then
                return
            end

            assert(u18.current ~= nil, "Selected outline ref is nil")
            assert(u49.current ~= nil, "Left handle initial position ref is nil")
            assert(u12.current ~= nil, "Left handle ref is nil")
            assert(u52.current ~= nil, "Right handle initial position ref is nil")
            assert(u15.current ~= nil, "Right handle ref is nil")

            local Scale = u18.current.DragUDim2.X.Scale
            local current = u49.current
            local current_2 = u52.current

            if current <= 0 and current_2 >= 1 then
                return
            end

            local v1 = math.clamp(Scale, -current, 1 - current_2)
            local v2 = current + v1
            local v3 = current_2 + v1

            u33(ReactOtter.instant(v2))
            u46(ReactOtter.instant(v3))
            a4(v2 * a7, v3 * a7)
        end,
        v12
    )
    local v13 = {a2}
    local u165 = useCallback(
        function() -- Line: 209; upvalues: u58 (val), DragHandle (upval), u49 (val), u52 (val), a2 (val)
            if u58.current ~= DragHandle.Segment then
                return
            end

            u58.current = nil
            u49.current = nil
            u52.current = nil

            a2()
        end,
        v13
    )
    local v14 = {a1, u73, u82, u97, u106, u111, u118, u131, u140, u145, u154, u160, u165}

    useEffect(
        function()
            -- Line: 220
            -- upvalues: a1 (val), u12 (val), u73 (val), u82 (val), u97 (val), u15 (val), u106 (val), u111 (val)
            -- upvalues: u118 (val), u24 (val), u131 (val), u140 (val), u145 (val), u18 (val), u154 (val), u160 (val)
            -- upvalues: u165 (val)
            if not a1 then
                return
            end

            local u1 = {}

            if u12.current then
                table.insert(u1, (u12.current.DragStart:Connect(u73)))
                table.insert(u1, (u12.current.DragContinue:Connect(u82)))
                table.insert(u1, (u12.current.DragEnd:Connect(u97)))
            end

            if u15.current then
                table.insert(u1, (u15.current.DragStart:Connect(u106)))
                table.insert(u1, (u15.current.DragContinue:Connect(u111)))
                table.insert(u1, (u15.current.DragEnd:Connect(u118)))
            end

            if u24.current then
                table.insert(u1, (u24.current.DragStart:Connect(u131)))
                table.insert(u1, (u24.current.DragContinue:Connect(u140)))
                table.insert(u1, (u24.current.DragEnd:Connect(u145)))
            end

            if u18.current then
                table.insert(u1, (u18.current.DragStart:Connect(u154)))
                table.insert(u1, (u18.current.DragContinue:Connect(u160)))
                table.insert(u1, (u18.current.DragEnd:Connect(u165)))
            end

            return function() -- Line: 251; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        v14
    )

    return {
        dragContainerRef = v1,
        leftHandleRef = u12,
        rightHandleRef = u15,
        scrubberDisplayRef = u21,
        scrubberRef = u24,
        segmentRef = u18,
        leftHandlePosition = u32,
        rightHandlePosition = u45,
    }
end