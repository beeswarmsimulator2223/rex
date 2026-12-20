-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useGlobalFocusHandler
-- Decompile time: 85.63 ms

local RunService = game:GetService("RunService")
local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local UserInputService = game:GetService("UserInputService")
local SessionService = game:GetService("SessionService")
local Parent = FocusNavigationUtils.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local MessageBus = require(Parent.MessageBus).MessageBus
local Navigation = require(Parent.Navigation)
local Responsive = require(Parent.Responsive)
local SessionType = require(Parent.Sessionization).SessionType
local useLastInputMethod = require(FocusNavigationUtils.useLastInputMethod)
local useLastInputMode = require(FocusNavigationUtils.useLastInputMode)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local useFocusedGuiObject = ReactFocusNavigation.useFocusedGuiObject
local useRegistryEntry = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useRegistryEntry
local useRegistryEntries = require(FocusNavigationUtils.FocusNavigableSurfaceRegistry).useRegistryEntries
local FocusNavigableSurfaceIdentifierEnum = require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)
local useAutoFocus = require(FocusNavigationUtils.useAutoFocus)
local useDescendantHasFocus = require(FocusNavigationUtils.useDescendantHasFocus)
local useAnyDescendantHasFocus = require(FocusNavigationUtils.useAnyDescendantHasFocus)
local isFocusInContainer = require(FocusNavigationUtils.isFocusInContainer)
local GlobalFocusTelemetry = require(FocusNavigationUtils.GlobalFocusTelemetry)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local u90 = game:DefineFastInt("AutoFocusFailsafeThreshold", 5)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppIaHomeSubTab = SharedFlags.FFlagAppIaHomeSubTab
local FFlagLuaAppResponsiveEnginePreferredInput = SharedFlags.FFlagLuaAppResponsiveEnginePreferredInput
local FFlagSearchAllRegistryEntriesForAutoFocus = SharedFlags.FFlagSearchAllRegistryEntriesForAutoFocus
local FFlagFixGlobalFocusPriority = require(script.Parent.FFlagFixGlobalFocusPriority)
local FFlagGamepadDisconnectAutoFocusSuppression = require(script.Parent.Flags.FFlagGamepadDisconnectAutoFocusSuppression)
local FFlagFixStaleGlobalFocus = SharedFlags.FFlagFixStaleGlobalFocus
local u109 = {
    [Enum.UserInputType.MouseButton1] = true,
    [Enum.UserInputType.MouseButton2] = true,
    [Enum.UserInputType.MouseButton3] = true,
    [Enum.UserInputType.Touch] = true,
}
local u120 = MessageBus.Subscriber.new()

local function gameLeaveMessageValidator(a1) -- Line: 52
    if typeof(a1) == "table" then
        return true
    end

    return false
end

local function createGlobalFocusFailureDetection(a1)
    -- Line: 60
    -- upvalues: RunService (val), u90 (val)
    -- types: a1: function
    local u1 = false
    local u2 = 0

    return (RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 63
        -- upvalues: u2 (ref), u90 (upval), u1 (ref), a1 (val)
        u2 = u2 + a1_2

        if u90 < u2 and not u1 then
            a1()

            u1 = true
            u2 = 0
        end
    end))
end

local function createGameLeaveSubscription(a1)
    -- Line: 78
    -- upvalues: MessageBus (val), u120 (val), gameLeaveMessageValidator (val), u90 (val)
    -- types: a1: function
    local u5 = MessageBus.getMessageId("Game", "onGameLeave")
    local u6 = nil

    u120:subscribe(
        {mid = u5, validateParams = gameLeaveMessageValidator},
        function(a1_2) -- Line: 85; upvalues: u6 (ref), u90 (upval), a1 (val)
            u6 = task.delay(
                u90,
                function() -- Line: 86; upvalues: a1 (upval)
                    a1()
                end
            )
        end
    )

    return {
        unsubscribe = function() -- Line: 91; upvalues: u120 (upval), u5 (val), u6 (ref)
            u120:unsubscribeWithMsgId(u5)

            if u6 then
                task.cancel(u6)
            end
        end,
    }
end

return function(a1)
    -- Line: 104
    -- upvalues: useLastInputMethod (val), useFocusGuiObject (val), useFocusedGuiObject (val), React (val)
    -- upvalues: useLastInputMode (val), FFlagLuaAppResponsiveEnginePreferredInput (val), Responsive (val)
    -- upvalues: SessionService (val), SessionType (val), GlobalFocusTelemetry (val), UserInputService (val), u109 (val)
    -- upvalues: Navigation (val), FFlagFixStaleGlobalFocus (val), useRegistryEntry (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FFlagAppIaHomeSubTab (val), useSelector (val)
    -- upvalues: FFlagGamepadDisconnectAutoFocusSuppression (val), CentralOverlayType (val), useAutoFocus (val)
    -- upvalues: useDescendantHasFocus (val), FFlagSearchAllRegistryEntriesForAutoFocus (val), useRegistryEntries (val)
    -- upvalues: useAnyDescendantHasFocus (val), FFlagFixGlobalFocusPriority (val), isFocusInContainer (val)
    -- upvalues: RunService (val), u90 (val), createGameLeaveSubscription (val)
    -- types: a1: boolean?
    local index, routeName, state, u10, u110, u114, u118, u122, u126, u130, u134, u138, u14, u142, u146, u152, u156,
        u159, u18, u2, u23, u237, u241, u362, u4, u586, u6, u66, u85, u89, u984, useEffect_2, useMemo, v1, v2, v3, v4,
        v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23
    local dispatch = 0

    while true do
        if dispatch < 67 then
            if dispatch < 33 then
                if dispatch < 16 then
                    if dispatch < 8 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    u2 = useLastInputMethod()
                                    u4 = useFocusGuiObject()
                                    u6 = useFocusedGuiObject()
                                    u10 = React.useRef(u6)
                                    u14 = React.useRef(false)
                                    dispatch = if useLastInputMode() == "Focus" then 2 else 1
                                else
                                    u18 = false
                                    dispatch = 3
                                end
                            elseif dispatch < 3 then
                                u18 = true
                                dispatch = 3
                            else
                                dispatch = if not FFlagLuaAppResponsiveEnginePreferredInput then 5 else 4
                            end
                        elseif dispatch < 6 then
                            u23 = if dispatch < 5 then Responsive.usePreferredInput() else nil
                            dispatch = 6
                        elseif dispatch < 7 then
                            v1 = {u6}
                            React.useEffect(
                                function()
                                    -- Line: 114
                                    -- upvalues: u6 (val), u10 (val), SessionService (upval), SessionType (upval)
                                    -- upvalues: u2 (val), u14 (val), GlobalFocusTelemetry (upval)
                                    if u6 ~= nil and u10.current == nil then
                                        SessionService:SetSession(SessionType.StructuralIdentifier.Level1, SessionType.StructuralIdentifier.FocusNavigation, u2)

                                        u10.current = u6
                                    end

                                    if u6 ~= nil and u14.current then
                                        GlobalFocusTelemetry.sendAutoFocusRecoveryCounter()

                                        u14.current = false
                                    end
                                end,
                                v1
                            )

                            useEffect_2 = React.useEffect
                            dispatch = if not FFlagLuaAppResponsiveEnginePreferredInput then 8 else 7
                        else
                            v1 = {u4, u23}
                            dispatch = 9
                        end
                    elseif dispatch < 12 then
                        if dispatch < 10 then
                            if dispatch < 9 then
                                v1 = {u4}
                                dispatch = 9
                            else
                                useEffect_2(
                                    function()
                                        -- Line: 130
                                        -- upvalues: UserInputService (upval)
                                        -- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (upval), u23 (val)
                                        -- upvalues: Responsive (upval), u109 (upval), u10 (val), SessionService (upval)
                                        -- upvalues: SessionType (upval), u4 (val)
                                        local u5 = UserInputService.LastInputTypeChanged:Connect(function(a1)
                                            -- Line: 131
                                            -- upvalues: FFlagLuaAppResponsiveEnginePreferredInput (upval), u23 (upval)
                                            -- upvalues: Responsive (upval), u109 (upval), u10 (upval)
                                            -- upvalues: SessionService (upval), SessionType (upval), u4 (upval)
                                            local v1

                                            if not FFlagLuaAppResponsiveEnginePreferredInput then
                                                v1 = u109[a1]
                                            else
                                                v1 = false

                                                if u23 ~= Responsive.Input.Directional then
                                                    v1 = u109[a1]
                                                end
                                            end

                                            if v1 then
                                                if u10.current ~= nil then
                                                    SessionService:RemoveSession(SessionType.StructuralIdentifier.FocusNavigation)

                                                    u10.current = nil
                                                    u4(nil)

                                                    return
                                                end

                                                u4(nil)
                                            end
                                        end)
                                        return function() -- Line: 146; upvalues: u5 (val)
                                            u5:Disconnect()
                                        end
                                    end,
                                    v1
                                )

                                v23 = Navigation.useNavigation()
                                dispatch = if not v23 then 11 else 10
                            end
                        else
                            state = if dispatch < 11 then v23.state else nil
                            dispatch = 12
                        end
                    elseif dispatch < 14 then
                        if dispatch < 13 then
                            dispatch = if not state then 14 else 13
                        else
                            index = state.index
                            dispatch = 15
                        end
                    elseif dispatch < 15 then
                        index = nil
                        dispatch = 15
                    else
                        u66 = React.useRef(index)
                        v2 = {index, u18}

                        React.useEffect(
                            function()
                                -- Line: 159
                                -- upvalues: u18 (val), u66 (val), index (val), FFlagFixStaleGlobalFocus (upval)
                                -- upvalues: u4 (val)
                                if u18
                                    and u66.current ~= nil
                                    and index ~= nil
                                    and u66.current < index then
                                    if not FFlagFixStaleGlobalFocus then
                                        u66.current = index
                                    end

                                    u4(nil)
                                end

                                if FFlagFixStaleGlobalFocus then
                                    u66.current = index
                                end
                            end,
                            v2
                        )

                        u85 = React.useRef(nil)
                        u89 = React.useRef(nil)
                        v2 = Navigation.getCurrentRouteState(v23)
                        dispatch = if not v2 then 17 else 16
                    end
                elseif dispatch < 24 then
                    if dispatch < 20 then
                        if dispatch < 18 then
                            routeName = if dispatch < 17 then v2.routeName else nil
                            dispatch = 18
                        elseif dispatch < 19 then
                            v3 = {routeName}
                            React.useEffect(
                                function() -- Line: 183; upvalues: routeName (val), u85 (val), u89 (val)
                                    if routeName ~= u85.current then
                                        u89.current = u85.current
                                        u85.current = routeName
                                    end
                                end,
                                v3
                            )

                            u110 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.NavBar)
                            u114 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.RouterView)
                            u118 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
                            u122 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
                            u126 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PopUp)
                            u130 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
                            u134 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SearchBar)
                            u138 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PeekView)
                            u142 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.SubRouterView)
                            u146 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.Auxiliary)
                            dispatch = if not FFlagAppIaHomeSubTab then 20 else 19
                        else
                            u152 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.HeaderView)
                            dispatch = 21
                        end
                    elseif dispatch < 22 then
                        if dispatch < 21 then
                            u152 = nil
                            dispatch = 21
                        else
                            u156 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.Drawer)
                            u159 = useSelector(function(a1) -- Line: 204
                                return a1.CentralOverlay.OverlayType
                            end)
                            v4 = false
                            dispatch = if not FFlagGamepadDisconnectAutoFocusSuppression then 27 else 22
                        end
                    elseif dispatch < 23 then
                        v5 = false
                        dispatch = if u159 ~= CentralOverlayType.GamepadDisconnected then 26 else 23
                    else
                        dispatch = if u122 == nil then 25 else 24
                    end
                elseif dispatch < 28 then
                    if dispatch < 26 then
                        v5 = not (dispatch < 25)
                        dispatch = 26
                    elseif dispatch < 27 then
                        v4 = v5
                        dispatch = 27
                    else
                        useMemo = React.useMemo
                        v6 = {}
                        dispatch = if not FFlagAppIaHomeSubTab then 29 else 28
                    end
                elseif dispatch < 30 then
                    v16 = if dispatch < 29 then u152 else nil
                    dispatch = 30
                elseif dispatch < 31 then
                    v6[1] = u122
                    v6[2] = u114
                    v6[3] = u110
                    v6[4] = u118
                    v6[5] = u130
                    v6[6] = u126
                    v6[7] = u138
                    v6[8] = u142
                    v6[9] = u146
                    v6[10] = v16
                    v6[11] = u134
                    v6[12] = u156
                    u237 = useMemo(
                        function()
                            -- Line: 237
                            -- upvalues: u122 (val), u118 (val), u130 (val), u126 (val), u138 (val), u156 (val)
                            -- upvalues: u114 (val), u142 (val), u110 (val), u134 (val), u146 (val)
                            -- upvalues: FFlagAppIaHomeSubTab (upval), u152 (val)
                            local v1 = {}

                            if u122 then
                                table.insert(v1, u122)
                                return v1
                            end

                            if u118 then
                                table.insert(v1, u118)
                                return v1
                            end

                            if u130 then
                                table.insert(v1, u130)
                                return v1
                            end

                            if u126 then
                                table.insert(v1, u126)
                                return v1
                            end

                            if u138 then
                                table.insert(v1, u138)
                                return v1
                            end

                            if u156 then
                                table.insert(v1, u156)
                                return v1
                            end

                            if u114 then
                                table.insert(v1, u114)
                            end

                            if u142 then
                                table.insert(v1, u142)
                            end

                            if u110 then
                                table.insert(v1, u110)
                            end

                            if u134 then
                                table.insert(v1, u134)
                            end

                            if u146 then
                                table.insert(v1, u146)
                            end

                            if FFlagAppIaHomeSubTab and u152 then
                                table.insert(v1, u152)
                            end

                            return v1
                        end,
                        v6
                    )
                    u241 = useAutoFocus(u237, 0.1)
                    v6 = useDescendantHasFocus(u110)
                    v7 = useDescendantHasFocus(u114)
                    v8 = nil
                    dispatch = if not FFlagSearchAllRegistryEntriesForAutoFocus then 32 else 31
                elseif dispatch < 32 then
                    v8 = useAnyDescendantHasFocus((useRegistryEntries(FocusNavigableSurfaceIdentifierEnum.RouterView)))
                    dispatch = 32
                else
                    v9 = useDescendantHasFocus(u118)
                    v10 = useDescendantHasFocus(u122)
                    v11 = useDescendantHasFocus(u130)
                    v12 = useDescendantHasFocus(u126)
                    v13 = useDescendantHasFocus(u134)
                    v14 = useDescendantHasFocus(u142)
                    v15 = useDescendantHasFocus(u146)
                    v16 = useDescendantHasFocus(u138)
                    dispatch = if not FFlagAppIaHomeSubTab then 34 else 33
                end
            elseif dispatch < 50 then
                if dispatch < 41 then
                    if dispatch < 37 then
                        if dispatch < 35 then
                            v17 = if dispatch < 34 then useDescendantHasFocus(u152) else false
                            dispatch = 35
                        elseif dispatch < 36 then
                            v18 = useDescendantHasFocus(u156)
                            dispatch = if not u122 then 37 else 36
                        else
                            v19 = v10
                            dispatch = 57
                        end
                    elseif dispatch < 39 then
                        if dispatch < 38 then
                            dispatch = if not u118 then 39 else 38
                        else
                            v19 = v9
                            dispatch = 57
                        end
                    elseif dispatch < 40 then
                        dispatch = if not u130 then 41 else 40
                    else
                        v19 = v11
                        dispatch = 57
                    end
                elseif dispatch < 45 then
                    if dispatch < 43 then
                        if dispatch < 42 then
                            dispatch = if not u126 then 43 else 42
                        else
                            v19 = v12
                            dispatch = 57
                        end
                    elseif dispatch < 44 then
                        dispatch = if not u138 then 45 else 44
                    else
                        v19 = v16
                        dispatch = 57
                    end
                elseif dispatch < 47 then
                    if dispatch < 46 then
                        dispatch = if not u156 then 47 else 46
                    else
                        v19 = v18
                        dispatch = 57
                    end
                elseif dispatch < 48 then
                    v20 = v6
                    dispatch = if v20 then 56 else 48
                elseif dispatch < 49 then
                    dispatch = if not FFlagSearchAllRegistryEntriesForAutoFocus then 50 else 49
                else
                    v20 = v8
                    dispatch = 51
                end
            elseif dispatch < 58 then
                if dispatch < 54 then
                    if dispatch < 52 then
                        if dispatch < 51 then
                            v20 = v7
                            dispatch = 51
                        else
                            dispatch = if v20 then 56 else 52
                        end
                    elseif dispatch < 53 then
                        v20 = v13
                        dispatch = if v20 then 56 else 53
                    else
                        v20 = v14
                        dispatch = if v20 then 56 else 54
                    end
                elseif dispatch < 56 then
                    if dispatch < 55 then
                        v20 = v15
                        dispatch = if v20 then 56 else 55
                    else
                        v20 = FFlagAppIaHomeSubTab and v17
                        dispatch = 56
                    end
                elseif dispatch < 57 then
                    v19 = v20
                    dispatch = 57
                else
                    u362 = React.useRef(u237)
                    dispatch = if not FFlagFixStaleGlobalFocus then 59 else 58
                end
            elseif dispatch < 62 then
                if dispatch < 60 then
                    if dispatch < 59 then
                        u586 = nil
                        dispatch = 97
                    else
                        dispatch = if not u122 then 62 else 60
                    end
                elseif dispatch < 61 then
                    dispatch = if v10 then 62 else 61
                else
                    u586 = true
                    dispatch = 97
                end
            elseif dispatch < 64 then
                dispatch = if dispatch < 63 then if not u118 then 65 else 63 else if v9 then 65 else 64
            elseif dispatch < 65 then
                u586 = true
                dispatch = 97
            else
                dispatch = if dispatch < 66 then if not u130 then 68 else 66 else if v11 then 68 else 67
            end
        elseif dispatch < 100 then
            if dispatch < 83 then
                if dispatch < 75 then
                    if dispatch < 71 then
                        if dispatch < 69 then
                            if dispatch < 68 then
                                u586 = true
                                dispatch = 97
                            else
                                dispatch = if not u126 then 71 else 69
                            end
                        elseif dispatch < 70 then
                            dispatch = if v12 then 71 else 70
                        else
                            u586 = true
                            dispatch = 97
                        end
                    elseif dispatch < 73 then
                        dispatch = if dispatch < 72 then
                            if not u138 then 74 else 72
                        else
                            if v16 then 74 else 73
                    elseif dispatch < 74 then
                        u586 = true
                        dispatch = 97
                    else
                        dispatch = if not u156 then 77 else 75
                    end
                elseif dispatch < 79 then
                    if not (dispatch < 77) then
                        dispatch = if dispatch < 78 then
                            if not u114 then 80 else 78
                        else
                            if v7 then 80 else 79
                    elseif dispatch < 76 then
                        dispatch = if v18 then 77 else 76
                    else
                        u586 = true
                        dispatch = 97
                    end
                elseif dispatch < 81 then
                    if dispatch < 80 then
                        u586 = true
                        dispatch = 97
                    else
                        dispatch = if not u142 then 83 else 81
                    end
                elseif dispatch < 82 then
                    dispatch = if v14 then 83 else 82
                else
                    u586 = true
                    dispatch = 97
                end
            elseif dispatch < 91 then
                if dispatch < 87 then
                    if dispatch < 85 then
                        dispatch = if dispatch < 84 then
                            if not u110 then 86 else 84
                        else
                            if v6 then 86 else 85
                    elseif dispatch < 86 then
                        u586 = true
                        dispatch = 97
                    else
                        dispatch = if not u134 then 89 else 87
                    end
                elseif not (dispatch < 89) then
                    dispatch = if dispatch < 90 then
                        if not u146 then 92 else 90
                    else
                        if v15 then 92 else 91
                elseif dispatch < 88 then
                    dispatch = if v13 then 89 else 88
                else
                    u586 = true
                    dispatch = 97
                end
            elseif dispatch < 95 then
                if not (dispatch < 93) then
                    dispatch = if dispatch < 94 then
                        if not u152 then 96 else 94
                    else
                        if v17 then 96 else 95
                elseif dispatch < 92 then
                    u586 = true
                    dispatch = 97
                else
                    dispatch = if not FFlagAppIaHomeSubTab then 96 else 93
                end
            elseif not (dispatch < 97) then
                dispatch = if dispatch < 98 then
                    if FFlagFixStaleGlobalFocus then 125 else 98
                else
                    if dispatch < 99 then
                        if not FFlagFixGlobalFocusPriority then 125 else 99
                    else
                        if not u122 then 101 else 100
            else
                u586 = dispatch < 96
                dispatch = 97
            end
        elseif dispatch < 117 then
            if dispatch < 108 then
                if dispatch < 104 then
                    if dispatch < 102 then
                        if dispatch < 101 then
                            u586 = not v10
                            dispatch = 125
                        else
                            dispatch = if not u118 then 103 else 102
                        end
                    elseif dispatch < 103 then
                        u586 = not v9
                        dispatch = 125
                    else
                        dispatch = if not u130 then 105 else 104
                    end
                elseif dispatch < 106 then
                    if dispatch < 105 then
                        u586 = not v11
                        dispatch = 125
                    else
                        dispatch = if not u126 then 107 else 106
                    end
                elseif dispatch < 107 then
                    u586 = not v12
                    dispatch = 125
                else
                    dispatch = if not u138 then 109 else 108
                end
            elseif dispatch < 112 then
                if dispatch < 110 then
                    if dispatch < 109 then
                        u586 = not v16
                        dispatch = 125
                    else
                        dispatch = if not u156 then 111 else 110
                    end
                elseif dispatch < 111 then
                    u586 = not v18
                    dispatch = 125
                else
                    dispatch = if not u114 then 113 else 112
                end
            elseif dispatch < 114 then
                if dispatch < 113 then
                    u586 = not v7
                    dispatch = 125
                else
                    dispatch = if not u142 then 115 else 114
                end
            elseif dispatch < 115 then
                u586 = not v14
                dispatch = 125
            elseif dispatch < 116 then
                dispatch = if not u110 then 117 else 116
            else
                u586 = not v6
                dispatch = 125
            end
        elseif dispatch < 125 then
            if dispatch < 121 then
                if dispatch < 119 then
                    if dispatch < 118 then
                        dispatch = if not u134 then 119 else 118
                    else
                        u586 = not v13
                        dispatch = 125
                    end
                elseif dispatch < 120 then
                    dispatch = if not u146 then 121 else 120
                else
                    u586 = not v15
                    dispatch = 125
                end
            elseif dispatch < 123 then
                dispatch = if dispatch < 122 then
                    if not FFlagAppIaHomeSubTab then 124 else 122
                else
                    if not u152 then 124 else 123
            else
                u586 = if dispatch < 124 then not v17 else false
                dispatch = 125
            end
        elseif dispatch < 129 then
            if dispatch < 127 then
                if dispatch < 126 then
                    v21 = {u237, u23, a1, u586, u4}
                    React.useEffect(
                        function()
                            -- Line: 382
                            -- upvalues: u586 (ref), FFlagFixStaleGlobalFocus (upval), u237 (val)
                            -- upvalues: isFocusInContainer (upval), u23 (val), Responsive (upval), u362 (val), a1 (val)
                            -- upvalues: u4 (val)
                            local v1 = u586

                            if FFlagFixStaleGlobalFocus then
                                local v2 = u237[1]
                                local v3 = false

                                if v2 ~= nil then
                                    v3 = not isFocusInContainer(v2)
                                end

                                v1 = v3
                            end

                            if u23 == Responsive.Input.Directional
                                and u362.current ~= u237
                                and not a1
                                and v1 then
                                u4(nil)
                            end

                            u362.current = u237
                        end,
                        v21
                    )

                    dispatch = if not FFlagLuaAppResponsiveEnginePreferredInput then 128 else 126
                else
                    u984 = true
                    dispatch = if u23 == Responsive.Input.Directional then 129 else 127
                end
            else
                if dispatch < 128 then end

                u984 = u18
                dispatch = 129
            end
        elseif dispatch < 131 then
            if dispatch < 130 then
                dispatch = if not u984 then 133 else 130
            else
                u984 = not v19
                dispatch = if not u984 then 133 else 131
            end
        elseif dispatch < 132 then
            u984 = not a1
            dispatch = if not u984 then 133 else 132
        else
            if not (dispatch < 133) then
                v22 = {u984, u241, u237, u6}
                React.useEffect(
                    function()
                        -- Line: 416
                        -- upvalues: u241 (val), u984 (val), GlobalFocusTelemetry (upval), u237 (val), u6 (val)
                        -- upvalues: u362 (val), u122 (val), u118 (val), u130 (val), u126 (val), u138 (val), u114 (val)
                        -- upvalues: u142 (val), u110 (val), u134 (val), u146 (val), u152 (val), u89 (val), u85 (val)
                        -- upvalues: u159 (val), u14 (val), RunService (upval), u90 (upval)
                        -- upvalues: createGameLeaveSubscription (upval)
                        local u8 = nil
                        local u18 = nil

                        local function setAutoFocusing() -- Line: 420; upvalues: u8 (ref), u241 (upval)
                            if u8 then
                                u8.cancel()
                            end

                            u8 = u241()
                        end

                        if u984 then
                            if u8 then
                                u8.cancel()
                            end

                            u8 = u241()

                            local function u9()
                                -- Line: 429
                                -- upvalues: GlobalFocusTelemetry (upval), u237 (upval), u6 (upval), u362 (upval)
                                -- upvalues: u122 (upval), u118 (upval), u130 (upval), u126 (upval), u138 (upval)
                                -- upvalues: u114 (upval), u142 (upval), u110 (upval), u134 (upval), u146 (upval)
                                -- upvalues: u152 (upval), u89 (upval), u85 (upval), u159 (upval), u14 (upval), u8 (ref)
                                -- upvalues: u241 (upval)
                                GlobalFocusTelemetry.sendAutoFocusFailureCounter(u237)

                                GlobalFocusTelemetry.sendAutoFocusFailureEvent(
                                    u6,
                                    u362.current,
                                    u237,
                                    {
                                        moderationOverlay = u122,
                                        centralOverlay = u118,
                                        contextualMenu = u130,
                                        popUp = u126,
                                        peekView = u138,
                                        routerView = u114,
                                        subRouterView = u142,
                                        globalNavBar = u110,
                                        searchBar = u134,
                                        auxiliaryView = u146,
                                        headerView = u152,
                                    },
                                    u89.current,
                                    u85.current,
                                    u159
                                )

                                u14.current = true

                                if u8 then
                                    u8.cancel()
                                end

                                u8 = u241()
                            end

                            local u10 = false
                            local u11 = 0
                            u18 = RunService.Heartbeat:Connect(function(a1)
                                -- Line: 63
                                -- upvalues: u11 (ref), u90 (upval), u10 (ref), u9 (val)
                                u11 = u11 + a1

                                if u90 < u11 and not u10 then
                                    u9()

                                    u10 = true
                                    u11 = 0
                                end
                            end)
                        end

                        local u26 = nil

                        if u984 then
                            u26 = createGameLeaveSubscription(setAutoFocusing)
                        end

                        return function() -- Line: 464; upvalues: u8 (ref), u26 (ref), u18 (ref)
                            if u8 then
                                u8.cancel()
                            end

                            if u26 then
                                u26.unsubscribe()
                            end

                            if u18 then
                                u18:Disconnect()
                            end
                        end
                    end,
                    v22
                )

                return
            end

            u984 = not v4
            dispatch = 133
        end
    end
end