-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.useSliderCapture
-- Decompile time: 14.27 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Services = require(Foundation.Utility.Wrappers.Services)
local GuiService = Services.GuiService
local RunService = Services.RunService
local ControlState = require(Foundation.Enums.ControlState)
local Flags = require(Foundation.Utility.Flags)
local InputMode = require(Foundation.Utility.Input.InputMode)
local getSelectionEntryDirection = require(script.Parent.getSelectionEntryDirection)
local useSliderCaptureKeys = require(script.Parent.useSliderCaptureKeys)
local useSliderDirectionalInput = require(script.Parent.useSliderDirectionalInput)

require(script.Parent.useSliderThumbs)

local function isCoreSelected(a1) -- Line: 68; upvalues: GuiService (val); types: a1: userdata?
    if a1 ~= nil and GuiService.SelectedObject ~= a1 then
        local success, err = pcall(function() -- Line: 72; upvalues: GuiService (upval)
            return GuiService.SelectedCoreObject
        end)
        return success and err == a1
    end

    return false
end

local function getSelection(a1) -- Line: 78; upvalues: GuiService (val); types: a1: boolean
    if a1 then
        return GuiService.SelectedCoreObject
    end

    return GuiService.SelectedObject
end

local function setSelection(a1, a2) -- Line: 82; upvalues: GuiService (val); types: a1: boolean, a2: userdata?
    if a1 then
        GuiService.SelectedCoreObject = a2
        return
    end

    GuiService.SelectedObject = a2
end

return function(a1)
    -- Line: 90
    -- upvalues: Flags (val), React (val), ControlState (val), useSliderCaptureKeys (val), GuiService (val)
    -- upvalues: InputMode (val), RunService (val), useSliderDirectionalInput (val), getSelectionEntryDirection (val)
    -- types: a1: table
    local thumbCount = if not Flags.FoundationSliderSharedCapture then
        #a1.thumbs
    else
        a1.thumbCount
    local v1, u11 = React.useState(ControlState.Initialize)
    local u15, u16 = React.useState(false)
    local v2, u21 = React.useState(1)
    local u26 = math.min(v2, thumbCount)
    local u30 = React.useRef(nil)
    local u34 = React.useRef(nil)
    local u38 = React.useRef(false)
    local u42 = React.useRef(false)
    local u49 = if not Flags.FoundationSliderSharedCapture then nil else React.useRef(false)
    local u55 = React.useRef(a1.lastInputMode)
    local v3 = u15

    if not v3 then
        v3 = true

        if v1 ~= ControlState.Selected then
            v3 = v1 == ControlState.SelectedPressed
        end
    end

    local v4 = {u15, thumbCount, u26}
    local v5 = React.useCallback(
        function() -- Line: 111; upvalues: u15 (val), u16 (val), thumbCount (val), u21 (val), u26 (val)
            if not u15 then
                u16(true)
                return
            end

            if thumbCount > 1 then
                u21(u26 % thumbCount + 1)
            end
        end,
        v4
    )
    v4 = false

    if a1.isListeningForCaptureKeys ~= false then
        v4 = v3 and not a1.isDisabled
    end

    useSliderCaptureKeys(v4, v5)

    local v6 = if not Flags.FoundationSliderSharedCapture then
        nil
    else
        React.useCallback(
            function() -- Line: 121; upvalues: u16 (val)
                u16(true)
            end,
            {}
        )
    v4 = if not Flags.FoundationSliderSharedCapture then
        nil
    else
        React.useCallback(
            function() -- Line: 127; upvalues: u16 (val)
                u16(false)
            end,
            {}
        )
    local useCallback_4 = React.useCallback
    local v7 = {a1.onExit}
    local u133 = useCallback_4(
        function()
            -- Line: 132
            -- upvalues: a1 (val), u16 (val), Flags (upval), u49 (val), u30 (val), GuiService (upval)
            if a1.onExit then
                a1.onExit()
            end

            u16(false)

            if not Flags.FoundationSliderSharedCapture then
                GuiService.SelectedObject = u30.current
                return
            end

            local current = u49.current
            local current_2 = u30.current

            if current then
                GuiService.SelectedCoreObject = current_2
                return
            end

            GuiService.SelectedObject = current_2
        end,
        v7
    )
    local useEffect = React.useEffect
    local v8 = {a1.isDisabled}

    useEffect(
        function() -- Line: 144; upvalues: a1 (val), u16 (val)
            if a1.isDisabled then
                u16(false)
            end
        end,
        v8
    )

    local useEffect_2 = React.useEffect
    v8 = {u15, a1.lastInputMode}

    useEffect_2(
        function() -- Line: 152; upvalues: a1 (val), u55 (val), u15 (val), InputMode (upval), u16 (val)
            local v1 = a1.lastInputMode ~= u55.current
            u55.current = a1.lastInputMode

            if u15
                and v1
                and a1.lastInputMode ~= nil
                and a1.lastInputMode ~= InputMode.Directional then
                u16(false)
            end
        end,
        v8
    )

    local useEffect_3 = React.useEffect
    v8 = {u15, a1.onCaptureStarted, a1.onCaptureEnded}

    useEffect_3(
        function() -- Line: 165; upvalues: u15 (val), u42 (val), a1 (val)
            if u15 == u42.current then
                return
            end

            u42.current = u15

            if not u15 then
                if a1.onCaptureEnded then
                    a1.onCaptureEnded()
                end

                return
            end

            if not a1.onCaptureStarted then
                return
            end

            a1.onCaptureStarted()
        end,
        v8
    )

    local u170 = React.useRef(a1.onCaptureEnded)
    u170.current = a1.onCaptureEnded

    React.useEffect(
        function() -- Line: 183; upvalues: u42 (val), u170 (val)
            return function() -- Line: 184; upvalues: u42 (upval), u170 (upval)
                if u42.current and u170.current then
                    u170.current()
                end
            end
        end,
        {}
    )

    local useEffect_5 = React.useEffect
    local v9 = {a1.rootRef}

    useEffect_5(
        function() -- Line: 191; upvalues: a1 (val), GuiService (upval), u30 (val), u34 (val)
            if a1.rootRef == nil then
                return
            end

            local SelectedObject = GuiService.SelectedObject
            local v1 = true

            if SelectedObject ~= a1.rootRef.current then
                v1 = false

                if SelectedObject ~= nil then
                    v1 = false

                    if a1.rootRef.current ~= nil then
                        v1 = SelectedObject:IsDescendantOf(a1.rootRef.current)

                        if v1 then
                            v1 = false

                            if SelectedObject ~= u30.current then
                                v1 = SelectedObject ~= u34.current
                            end
                        end
                    end
                end
            end

            if v1 then
                GuiService.SelectedObject = u30.current
            end

            local u41 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                -- Line: 196
                -- upvalues: GuiService (upval), a1 (upval), u30 (upval), u34 (upval)
                local SelectedObject = GuiService.SelectedObject
                local v1 = true

                if SelectedObject ~= a1.rootRef.current then
                    v1 = false

                    if SelectedObject ~= nil then
                        v1 = false

                        if a1.rootRef.current ~= nil then
                            v1 = SelectedObject:IsDescendantOf(a1.rootRef.current)

                            if v1 then
                                v1 = false

                                if SelectedObject ~= u30.current then
                                    v1 = SelectedObject ~= u34.current
                                end
                            end
                        end
                    end
                end

                if v1 then
                    GuiService.SelectedObject = u30.current
                end
            end)

            return function() -- Line: 214; upvalues: u41 (val)
                u41:Disconnect()
            end
        end,
        v9
    )

    v9 = {u15}
    React.useEffect(
        function()
            -- Line: 219
            -- upvalues: u15 (val), Flags (upval), u30 (val), GuiService (upval), u49 (val), u34 (val)
            -- upvalues: RunService (upval), u16 (val)
            local current, u13, v1

            if not u15 then
                return
            end

            if not Flags.FoundationSliderSharedCapture then
                u13 = nil
            else
                local current_2 = u30.current

                if current_2 == nil then
                    u13 = false
                elseif GuiService.SelectedObject ~= current_2 then
                    local success, err = pcall(function() -- Line: 72; upvalues: GuiService (upval)
                        return GuiService.SelectedCoreObject
                    end)
                    u13 = success

                    if u13 then
                        u13 = err == current_2
                    end
                else
                    u13 = false
                end
            end

            if Flags.FoundationSliderSharedCapture then
                u49.current = u13
            end

            if not Flags.FoundationSliderSharedCapture then
                current = u34.current
            else
                current = u34.current

                if not current then
                    current = u30.current
                end
            end

            if not Flags.FoundationSliderSharedCapture or not u13 then
                GuiService.SelectedObject = current
            else
                GuiService.SelectedCoreObject = current
            end

            local u71 = nil

            if not Flags.FoundationSliderSharedCapture then
                v1 = GuiService.SelectedObject ~= current
            else
                local SelectedCoreObject = if not u13 then
                    GuiService.SelectedObject
                else
                    GuiService.SelectedCoreObject
                v1 = SelectedCoreObject ~= current
            end

            if v1 then
                local u56 = 0
                u71 = RunService.Heartbeat:Connect(function()
                    -- Line: 250
                    -- upvalues: u56 (ref), Flags (upval), u13 (val), current (val), GuiService (upval), u71 (ref)
                    local v1
                    u56 = u56 + 1

                    if not Flags.FoundationSliderSharedCapture then
                        GuiService.SelectedObject = current
                        v1 = GuiService.SelectedObject == current
                    else
                        if not u13 then
                            GuiService.SelectedObject = current
                        else
                            GuiService.SelectedCoreObject = current
                        end

                        local SelectedCoreObject = if not u13 then
                            GuiService.SelectedObject
                        else
                            GuiService.SelectedCoreObject
                        v1 = SelectedCoreObject == current
                    end

                    if v1 then
                        if u71 then
                            u71:Disconnect()

                            u71 = nil
                        end
                    elseif u56 >= 10 and u71 then
                        u71:Disconnect()

                        u71 = nil
                    end
                end)
            end

            local v2 = if not Flags.FoundationSliderSharedCapture then
                "SelectedObject"
            else
                if not u13 then "SelectedObject" else "SelectedCoreObject"
            local u92 = (GuiService:GetPropertyChangedSignal(v2)):Connect(function()
                -- Line: 272
                -- upvalues: Flags (upval), u13 (val), GuiService (upval), current (val), u34 (upval), u71 (ref)
                -- upvalues: u16 (upval)
                local v1

                if not Flags.FoundationSliderSharedCapture then
                    v1 = GuiService.SelectedObject ~= u34.current
                else
                    local SelectedCoreObject = if not u13 then
                        GuiService.SelectedObject
                    else
                        GuiService.SelectedCoreObject
                    v1 = SelectedCoreObject ~= current
                end

                if v1 and u71 == nil then
                    u16(false)
                end
            end)

            return function()
                -- Line: 280
                -- upvalues: u92 (val), u71 (ref), Flags (upval), current (val), u13 (val), GuiService (upval)
                -- upvalues: u30 (upval)
                u92:Disconnect()

                if u71 then
                    u71:Disconnect()
                end

                if not Flags.FoundationSliderSharedCapture then
                    if current ~= nil and GuiService.SelectedObject == current then
                        GuiService.SelectedObject = u30.current
                    end

                    return
                end

                if current ~= nil then
                    local SelectedCoreObject = if not u13 then
                        GuiService.SelectedObject
                    else
                        GuiService.SelectedCoreObject

                    if SelectedCoreObject == current then
                        local current_2 = u30.current

                        if u13 then
                            GuiService.SelectedCoreObject = current_2
                            return
                        end

                        GuiService.SelectedObject = current_2
                    end
                end
            end
        end,
        v9
    )

    if not Flags.FoundationSliderSharedCapture then
        local useMemo_2 = React.useMemo
        v9 = {a1.thumbs, u26, a1.updateThumbValue, a1.clampToNeighbors, u133}
        v7 = useMemo_2(
            function() -- Line: 311; upvalues: a1 (val), u26 (val), u133 (val)
                return {
                    getValue = function() -- Line: 313; upvalues: a1 (upval), u26 (upval)
                        return a1.thumbs[u26].value:getValue()
                    end,
                    onStep = function(a1_2) -- Line: 316; upvalues: a1 (upval), u26 (upval); types: a1_2: number
                        a1.updateThumbValue(u26, a1.clampToNeighbors(u26, a1_2))
                    end,
                    onExit = u133,
                }
            end,
            v9
        )
    else
        local useMemo = React.useMemo
        v9 = {a1.getValue, a1.onStep, u26, u133}
        v7 = useMemo(
            function() -- Line: 299; upvalues: a1 (val), u26 (val), u133 (val)
                return {
                    getValue = function() -- Line: 301; upvalues: a1 (upval), u26 (upval)
                        return a1.getValue(u26)
                    end,
                    onStep = function(a1_2) -- Line: 304; upvalues: a1 (upval), u26 (upval); types: a1_2: number
                        a1.onStep(u26, a1_2)
                    end,
                    onExit = u133,
                }
            end,
            v9
        )
    end

    useSliderDirectionalInput(u15 and not a1.isDisabled, a1.step, a1.range, a1.isVertical, v7)

    local useCallback_5 = React.useCallback
    local v10 = {thumbCount, a1.isVertical}

    return {
        controlState = v1,
        isCaptured = u15,
        isSelected = v3,
        activeThumbIndex = u26,
        setActiveIndex = u21,
        onStateChanged = useCallback_5(
            function(a1_2)
                -- Line: 339
                -- upvalues: u11 (val), ControlState (upval), thumbCount (val), u38 (val), u21 (val)
                -- upvalues: getSelectionEntryDirection (upval), a1 (val)
                u11(a1_2)

                local v1 = true

                if a1_2 ~= ControlState.Selected then
                    v1 = a1_2 == ControlState.SelectedPressed
                end

                if thumbCount > 1 and v1 and not u38.current then
                    u21(if not ((getSelectionEntryDirection(a1.isVertical)) < 0) then 1 else thumbCount)
                end

                u38.current = v1
            end,
            v10
        ),
        startCapture = v6,
        endCapture = v4,
        focusTargetRef = u30,
        captureTargetRef = u34,
    }
end