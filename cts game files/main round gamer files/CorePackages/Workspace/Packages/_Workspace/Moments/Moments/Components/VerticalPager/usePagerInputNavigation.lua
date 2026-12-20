-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.usePagerInputNavigation
-- Decompile time: 13.99 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local UserInputService = game:GetService("UserInputService")
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useDescendantHasFocus = FocusNavigationUtils.useDescendantHasFocus
local useAutoFocus = FocusNavigationUtils.useAutoFocus
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

local pagerNavigation = require(script.Parent.pagerNavigation)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local PREVIOUS_EVENT = pagerNavigation.PREVIOUS_EVENT
local NEXT_EVENT = pagerNavigation.NEXT_EVENT
local KEYBOARD_KEY_EVENTS = pagerNavigation.KEYBOARD_KEY_EVENTS

local function isBlockingOverlay(a1, a2) -- Line: 59; types: a1: userdata?, a2: userdata?
    if a1 == nil then
        return false
    end

    if a2 == nil then
        return true
    end

    local v1 = false

    if a1 ~= a2 then
        v1 = not a2:IsDescendantOf(a1)
    end

    return v1
end

local function useHasBlockingOverlaySurface(a1)
    -- Line: 71
    -- upvalues: FocusNavigationUtils (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: userdata?
    local v1
    local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry
    local v2 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
    local v3 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
    local v4 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
    local v5 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PopUp)
    local v6 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PeekView)

    if v2 == nil then
        v1 = false
    elseif a1 ~= nil then
        v1 = false

        if v2 ~= a1 then
            v1 = not a1:IsDescendantOf(v2)
        end
    else
        v1 = true
    end

    if not v1 then
        if v3 == nil then
            v1 = false
        elseif a1 ~= nil then
            v1 = false

            if v3 ~= a1 then
                v1 = not a1:IsDescendantOf(v3)
            end
        else
            v1 = true
        end

        if not v1 then
            if v4 == nil then
                v1 = false
            elseif a1 ~= nil then
                v1 = false

                if v4 ~= a1 then
                    v1 = not a1:IsDescendantOf(v4)
                end
            else
                v1 = true
            end

            if not v1 then
                if v5 == nil then
                    v1 = false
                elseif a1 ~= nil then
                    v1 = false

                    if v5 ~= a1 then
                        v1 = not a1:IsDescendantOf(v5)
                    end
                else
                    v1 = true
                end

                if not v1 then
                    if v6 == nil then
                        return false
                    end

                    if a1 == nil then
                        return true
                    end

                    v1 = false

                    if v6 ~= a1 then
                        v1 = not a1:IsDescendantOf(v6)
                    end
                end
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 85
    -- upvalues: React (val), useDescendantHasFocus (val), FFlagMomentsContextualMenuFocusNavigation (val)
    -- upvalues: useHasBlockingOverlaySurface (val), useAutoFocus (val), useLastInputMode (val), pagerNavigation (val)
    -- upvalues: PREVIOUS_EVENT (val), InputHandlers (val), NEXT_EVENT (val), ReactFocusNavigation (val)
    -- upvalues: UserInputService (val), Constants (val), KEYBOARD_KEY_EVENTS (val)
    -- types: a1: table
    local active = a1.active
    local keyboardNavigation = a1.keyboardNavigation
    local u6 = React.useRef(a1.goNext)
    u6.current = a1.goNext
    local u11 = React.useRef(a1.goPrevious)
    u11.current = a1.goPrevious
    local v1, u17 = React.useState(nil)
    local u20 = useDescendantHasFocus(v1)
    local u26 = false

    if FFlagMomentsContextualMenuFocusNavigation then
        u26 = useHasBlockingOverlaySurface(v1)
    end

    local u32 = useAutoFocus(
        {v1},
        0.1
    )
    local v2 = useLastInputMode() == "Focus"
    local u51 = active

    if u51 then
        u51 = false

        if v1 ~= nil then
            u51 = not u20

            if u51 then
                u51 = v2

                if u51 then
                    u51 = not (FFlagMomentsContextualMenuFocusNavigation and u26)
                end
            end
        end
    end

    local v3 = {u51, u32}
    React.useEffect(
        function() -- Line: 120; upvalues: u51 (val), u32 (val)
            local u4 = nil

            if u51 then
                u4 = u32()
            end

            return function() -- Line: 125; upvalues: u4 (ref)
                if u4 then
                    u4.cancel()
                end
            end
        end,
        v3
    )

    v3 = {active, keyboardNavigation}
    local v4 = React.useMemo(
        function() -- Line: 133; upvalues: pagerNavigation (upval), active (val), keyboardNavigation (val)
            return pagerNavigation.buildEventMap(active, keyboardNavigation)
        end,
        v3
    )
    local u92 = ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 137
                -- upvalues: PREVIOUS_EVENT (upval), InputHandlers (upval), u11 (val), NEXT_EVENT (upval), u6 (val)
                local v1 = {}
                local v2 = PREVIOUS_EVENT
                v1[v2] = {
                    handler = InputHandlers.onRelease(function() -- Line: 140; upvalues: u11 (upval)
                        u11.current()
                    end),
                }
                v2 = NEXT_EVENT
                v1[v2] = {
                    handler = InputHandlers.onRelease(function() -- Line: 145; upvalues: u6 (upval)
                        u6.current()
                    end),
                }

                return v1
            end,
            {}
        ),
        (ReactFocusNavigation.useEventMap(v4))
    )
    local v5 = {active, u20}

    React.useEffect(
        function()
            -- Line: 157
            -- upvalues: active (val), u20 (val), UserInputService (upval), pagerNavigation (upval), Constants (upval)
            -- upvalues: u11 (val), u6 (val)
            if active and u20 then
                local u2 = 0
                local u8 = UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 162
                    -- upvalues: pagerNavigation (upval), Constants (upval), u2 (ref), u11 (upval), u6 (upval)
                    -- types: a1: userdata
                    if a1.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                        return
                    end

                    local v1 = pagerNavigation.thumbstickDirection(a1.Position.Y, Constants.THUMBSTICK_THRESHOLD)

                    if v1 == nil then
                        return
                    end

                    local v2 = os.clock()

                    if v2 - u2 < Constants.THUMBSTICK_COOLDOWN_SECONDS then
                        return
                    end

                    u2 = v2

                    if v1 == "previous" then
                        u11.current()
                        return
                    end

                    u6.current()
                end)

                return function() -- Line: 181; upvalues: u8 (val)
                    u8:Disconnect()
                end
            end
        end,
        v5
    )

    v5 = {active, keyboardNavigation, u26}
    React.useEffect(
        function()
            -- Line: 188
            -- upvalues: active (val), keyboardNavigation (val), FFlagMomentsContextualMenuFocusNavigation (upval)
            -- upvalues: u26 (ref), UserInputService (upval), KEYBOARD_KEY_EVENTS (upval), PREVIOUS_EVENT (upval)
            -- upvalues: u11 (val), NEXT_EVENT (upval), u6 (val)
            if active and keyboardNavigation == "global" then
                if FFlagMomentsContextualMenuFocusNavigation and u26 then
                    return
                end

                local u9 = UserInputService.InputBegan:Connect(function(a1, a2)
                    -- Line: 196
                    -- upvalues: KEYBOARD_KEY_EVENTS (upval), PREVIOUS_EVENT (upval), u11 (upval), NEXT_EVENT (upval)
                    -- upvalues: u6 (upval)
                    -- types: a1: userdata, a2: boolean
                    if a2 then
                        return
                    end

                    local v1 = KEYBOARD_KEY_EVENTS[a1.KeyCode]

                    if v1 == PREVIOUS_EVENT then
                        u11.current()
                        return
                    end

                    if v1 == NEXT_EVENT then
                        u6.current()
                    end
                end)

                return function() -- Line: 207; upvalues: u9 (val)
                    u9:Disconnect()
                end
            end
        end,
        v5
    )

    return (React.useCallback(
        function(a1) -- Line: 216; upvalues: u92 (val), u17 (val); types: a1: userdata?
            u92(a1)
            u17(a1)
        end,
        {u92}
    ))
end