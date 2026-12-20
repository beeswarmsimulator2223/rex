-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useTimelineSeekController
-- Decompile time: 6.05 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GuiService = game:GetService("GuiService")
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local computeSeekFraction = require(MomentsCreation.Utils.computeSeekFraction)
local FFlagMomentsTTSScrubberDragInOverlay = require(MomentsCreation.Flags.FFlagMomentsTTSScrubberDragInOverlay)
local FFlagMomentsScrubberSeekOnRelease = require(MomentsCreation.Flags.FFlagMomentsScrubberSeekOnRelease)

require(MomentsCreation.Types.CreationFlowTypes)

local EngineFeature = game:GetEngineFeature("UIDragDetectorFixEventPositionEnabled")

return function(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: useRef (val), FFlagMomentsTTSScrubberDragInOverlay (val), FFlagMomentsScrubberSeekOnRelease (val)
    -- upvalues: useMemo (val), Signals (val), useDeviceInsets (val), useCallback (val), computeSeekFraction (val)
    -- upvalues: EngineFeature (val), GuiService (val), useEffect (val)
    -- types: a2: function?, a3: boolean, a4: boolean
    local u6 = useRef(nil)
    local u9 = useRef(nil)
    local u15 = nil

    if FFlagMomentsTTSScrubberDragInOverlay then
        u15 = useRef(nil)
    end

    local u18 = useRef(false)
    local u21 = useRef(false)
    local u29 = nil
    local get = nil
    local set = nil

    if FFlagMomentsScrubberSeekOnRelease then
        u29 = useRef(nil)
        local v1 = useMemo(
            function() -- Line: 64; upvalues: Signals (upval)
                local v1, v2 = Signals.createSignal(nil)
                return {get = v1, set = v2}
            end,
            {}
        )
        get = v1.get
        set = v1.set
    end

    local u37 = useDeviceInsets()
    local v2 = {a1, a2, set}
    local u52 = useCallback(
        function(a1_2)
            -- Line: 74
            -- upvalues: u6 (val), computeSeekFraction (upval), a1 (val), FFlagMomentsScrubberSeekOnRelease (upval)
            -- upvalues: set (ref), u29 (ref), a2 (val)
            -- types: a1_2: number
            local current = u6.current

            if not current then
                return
            end

            local v1 = computeSeekFraction(a1_2, current.AbsolutePosition.X, current.AbsoluteSize.X)
            local v2 = v1 * a1.getDuration(false)

            if FFlagMomentsScrubberSeekOnRelease and set and u29 then
                set(v1)

                u29.current = v2

                return
            end

            a1.seek(v2)

            if a2 then
                a2(v2)
            end
        end,
        v2
    )
    local v3 = {u37}
    local u57 = useCallback(
        function(a1)
            -- Line: 98
            -- upvalues: EngineFeature (upval), GuiService (upval), u37 (val)
            -- types: a1: userdata
            if EngineFeature then
                return a1.X
            end

            return a1.X - ((GuiService:GetGuiInset()).X + u37.left)
        end,
        v3
    )
    local v4 = {a1}
    local u63 = useCallback(
        function() -- Line: 107; upvalues: a1 (val), u21 (val)
            if a1.getIsPlaying(false) then
                u21.current = true
                a1.toggle()
            end
        end,
        v4
    )
    local v5 = {u63, u52, u57, a4}
    local u74 = useCallback(
        function(a1)
            -- Line: 114
            -- upvalues: u18 (val), a4 (val), u63 (val), u52 (val), u57 (val)
            -- types: a1: userdata
            u18.current = true

            if a4 then
                return
            end

            u63()
            u52(u57(a1))
        end,
        v5
    )
    local v6 = {u63, u52, u57, a4}
    local u82 = useCallback(
        function(a1)
            -- Line: 125
            -- upvalues: u18 (val), a4 (val), u63 (val), u52 (val), u57 (val)
            -- types: a1: userdata
            if not u18.current then
                return
            end

            if a4 then
                u63()
            end

            u52(u57(a1))
        end,
        v6
    )
    local v7 = {a1, a2, set}
    local u89 = useCallback(
        function()
            -- Line: 135
            -- upvalues: u18 (val), FFlagMomentsScrubberSeekOnRelease (upval), u29 (ref), set (ref), a1 (val), a2 (val)
            -- upvalues: u21 (val)
            if not u18.current then
                return
            end

            u18.current = false

            if FFlagMomentsScrubberSeekOnRelease and u29 and set then
                local current = u29.current
                u29.current = nil

                if current ~= nil then
                    a1.seek(current)

                    if a2 then
                        a2(current)
                    end
                end

                set(nil)
            end

            if u21.current and not a1.getIsPlaying(false) then
                a1.toggle()
            end

            u21.current = false
        end,
        v7
    )
    local v8 = {a3, u74, u82, u89}

    useEffect(
        function()
            -- Line: 158
            -- upvalues: a3 (val), u9 (val), u74 (val), u82 (val), u89 (val)
            -- upvalues: FFlagMomentsTTSScrubberDragInOverlay (upval), u15 (ref)
            if not a3 then
                return
            end

            local current = u9.current

            if current == nil then
                return
            end

            local u3 = {}
            local v1 = current.DragStart:Connect(u74)
            local v2 = current.DragContinue:Connect(u82)
            u3[1] = v1
            u3[2] = v2
            u3[3] = current.DragEnd:Connect(u89)

            if FFlagMomentsTTSScrubberDragInOverlay and u15 then
                local current_2 = u15.current

                if current_2 ~= nil then
                    table.insert(u3, (current_2.DragStart:Connect(u74)))
                    table.insert(u3, (current_2.DragContinue:Connect(u82)))
                    table.insert(u3, (current_2.DragEnd:Connect(u89)))
                end
            end

            return function() -- Line: 179; upvalues: u3 (val)
                for i, j in u3 do
                    j:Disconnect()
                end
            end
        end,
        v8
    )

    return {
        containerRef = u6,
        dragDetectorRef = u9,
        playheadDragDetectorRef = u15,
        getDragFraction = get,
    }
end