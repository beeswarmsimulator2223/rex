-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useMusicEditorController
-- Decompile time: 4.04 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local SegmentSelectorWidth = (require(MomentsCreation.Constants)).AudioWaveform.SegmentSelectorWidth

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 27
    -- upvalues: useRef (val), useAnimatedBinding (val), useCallback (val), SegmentSelectorWidth (val), ReactOtter (val)
    -- upvalues: useEffect (val)
    -- types: a1: boolean, a2: function, a3: function, a4: function, a6: number
    local u8 = useRef(nil)
    local u11 = useRef(nil)
    local u14, u15 = useAnimatedBinding(0)
    local u18 = useRef(nil)
    local v1 = {a3}
    local u23 = useCallback(
        function() -- Line: 40; upvalues: u18 (val), u14 (val), a3 (val)
            u18.current = u14:getValue()
            a3()
        end,
        v1
    )
    local v2 = {a6, a4}
    local u29 = useCallback(
        function()
            -- Line: 45
            -- upvalues: u8 (val), u11 (val), u18 (val), SegmentSelectorWidth (upval), a4 (val), a6 (val), u15 (val)
            -- upvalues: ReactOtter (upval)
            local current = u8.current
            local current_2 = u11.current

            if current ~= nil and current_2 ~= nil then
                local v1 = u18.current or 0
                local v2 = current.DragUDim2.X.Offset / SegmentSelectorWidth
                local v3 = current_2.AbsoluteSize.X / SegmentSelectorWidth

                if 0 < 1 - v3 then
                    return
                end

                local v4 = math.clamp(v1 + v2, 1 - v3, 0)
                a4(a6 * (-v4 / v3))
                u15(ReactOtter.instant(v4))
            end
        end,
        v2
    )
    local v3 = {a2}
    local u34 = useCallback(
        function() -- Line: 66; upvalues: u18 (val), a2 (val)
            u18.current = nil
            a2()
        end,
        v3
    )
    local v4 = {a1, u23, u29, u34}

    useEffect(
        function() -- Line: 71; upvalues: a1 (val), u8 (val), u23 (val), u29 (val), u34 (val)
            if not a1 then
                return
            end

            local u1 = {}
            local current = u8.current

            if current ~= nil then
                table.insert(u1, (current.DragStart:Connect(u23)))
                table.insert(u1, (current.DragContinue:Connect(u29)))
                table.insert(u1, (current.DragEnd:Connect(u34)))
            end

            return function() -- Line: 84; upvalues: u1 (val)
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
            -- Line: 91
            -- upvalues: u11 (val), a6 (val), SegmentSelectorWidth (upval), u15 (val), ReactOtter (upval), a5 (val)
            local current = u11.current

            if current ~= nil and not (a6 <= 0) then
                local v1 = current.AbsoluteSize.X / SegmentSelectorWidth
                u15(ReactOtter.instant(-a5.startTime / a6 * v1))
            end
        end,
        v4
    )

    return {waveformRef = u8, waveformPosition = u14, waveformDisplayRef = u11}
end