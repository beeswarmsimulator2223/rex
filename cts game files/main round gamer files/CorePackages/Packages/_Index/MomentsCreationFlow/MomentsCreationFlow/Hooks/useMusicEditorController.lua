-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useMusicEditorController
-- Decompile time: 4.04 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent

require(Parent.MomentsCommon)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local SegmentSelectorWidth = (require(MomentsCreationFlow.Constants)).AudioWaveform.SegmentSelectorWidth

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 19
    -- upvalues: useRef (val), useAnimatedBinding (val), useCallback (val), SegmentSelectorWidth (val), ReactOtter (val)
    -- upvalues: useEffect (val)
    -- types: a1: boolean, a2: function, a3: function, a4: function, a6: number
    local u8 = useRef(nil)
    local u11 = useRef(nil)
    local u14, u15 = useAnimatedBinding(0)
    local u18 = useRef(nil)
    local v1 = {a3}
    local u23 = useCallback(
        function() -- Line: 33; upvalues: u18 (val), u14 (val), a3 (val)
            u18.current = u14:getValue()
            a3()
        end,
        v1
    )
    local v2 = {a6, a4}
    local u29 = useCallback(
        function()
            -- Line: 38
            -- upvalues: u8 (val), u11 (val), u18 (val), SegmentSelectorWidth (upval), a4 (val), a6 (val), u15 (val)
            -- upvalues: ReactOtter (upval)
            local current = u8.current
            local current_2 = u11.current

            if current and current_2 then
                local current_3 = u18.current
                local v1 = current.DragUDim2.X.Offset / SegmentSelectorWidth
                local v2 = current_2.AbsoluteSize.X / SegmentSelectorWidth

                if 0 < 1 - v2 then
                    return
                end

                local v3 = math.clamp(current_3 + v1, 1 - v2, 0)
                a4(a6 * (-v3 / v2))
                u15(ReactOtter.instant(v3))
            end
        end,
        v2
    )
    local v3 = {a2}
    local u34 = useCallback(
        function() -- Line: 60; upvalues: u18 (val), a2 (val)
            u18.current = nil
            a2()
        end,
        v3
    )
    local v4 = {a1, u23, u29, u34}

    useEffect(
        function() -- Line: 65; upvalues: a1 (val), u8 (val), u23 (val), u29 (val), u34 (val)
            if not a1 then
                return
            end

            local u1 = {}

            if u8.current then
                table.insert(u1, (u8.current.DragStart:Connect(u23)))
                table.insert(u1, (u8.current.DragContinue:Connect(u29)))
                table.insert(u1, (u8.current.DragEnd:Connect(u34)))
            end

            return function() -- Line: 78; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        v4
    )

    v4 = {a5.startTime, a6}
    useEffect(
        function()
            -- Line: 85
            -- upvalues: u11 (val), SegmentSelectorWidth (upval), u15 (val), ReactOtter (upval), a5 (val), a6 (val)
            local current = u11.current

            if not current then
                return
            end

            local v1 = current.AbsoluteSize.X / SegmentSelectorWidth
            u15(ReactOtter.instant(-a5.startTime / a6 * v1))
        end,
        v4
    )

    return {waveformRef = u8, waveformPosition = u14, waveformDisplayRef = u11}
end