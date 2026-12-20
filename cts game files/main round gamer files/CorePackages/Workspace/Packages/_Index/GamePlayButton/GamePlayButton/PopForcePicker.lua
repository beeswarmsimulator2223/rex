-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PopForcePicker
-- Decompile time: 6.81 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local PopForcePickerModel = require(script.Parent.PopForcePickerModel)
local PopForcePickerStore = require(script.Parent.PopForcePickerStore)
local PopForcePickerView = require(script.Parent.PopForcePickerView)
local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local u38 = {
    [Enum.KeyCode.ButtonB] = NavigateBack,
    [Enum.KeyCode.Escape] = NavigateBack,
}

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: React (val), PopForcePickerStore (val), SignalsReact (val), Foundation (val), NavigateBack (val)
    -- upvalues: InputHandlers (val), FocusNavigationUtils (val), u38 (val), PopForcePickerModel (val)
    -- upvalues: PopForcePickerView (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.store, a1.getService}
    local u7 = useMemo(
        function() -- Line: 26; upvalues: a1 (val), PopForcePickerStore (upval)
            local store = a1.store

            if not store then
                if a1.getService then
                    return (PopForcePickerStore.createStore(a1.getService))
                end

                store = PopForcePickerStore.getStore(false)
            end

            return store
        end,
        v1
    )
    local u11 = SignalsReact.useSignalState(u7.getSelection)
    v1 = SignalsReact.useSignalState(u7.getSupported)
    local v2 = React.useRef(nil)
    local u23, u24 = React.useState(false)
    local v3, u29 = React.useState(false)
    local u33, u34 = React.useState({})
    local v4, u39 = React.useState(nil)
    local v5 = Foundation.Hooks.useTokens()
    local u47 = Foundation.Hooks.useOverlay()
    local v6, u55 = React.useState(Vector2.new(1024, 768))
    local v7, u60 = React.useState(0)
    local v8 = React.useCallback(
        function(a1) -- Line: 40; upvalues: u60 (val); types: a1: userdata
            u60(a1.AbsoluteCanvasSize.Y)
        end,
        {}
    )
    local v9 = {u47, u23}

    React.useLayoutEffect(
        function() -- Line: 43; upvalues: u47 (val), u23 (val), u55 (val)
            if u47 and u23 then
                u55(u47.AbsoluteSize)

                local u15 = (u47:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 47
                    -- upvalues: u55 (upval), u47 (upval)
                    u55(u47.AbsoluteSize)
                end)

                return function() -- Line: 52; upvalues: u15 (val)
                    u15:Disconnect()
                end
            end

            return nil
        end,
        v9
    )

    v9 = {u7}
    React.useEffect(
        function() -- Line: 57; upvalues: u7 (val)
            u7.refresh()
        end,
        v9
    )

    local u83 = React.useCallback(
        function() -- Line: 61; upvalues: u24 (val)
            u24(false)
        end,
        {}
    )
    local v10 = {u83}
    v9 = FocusNavigationUtils.useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = u23 and v1,
        eventMap = u38,
        eventHandlers = React.useMemo(
            function() -- Line: 64; upvalues: NavigateBack (upval), InputHandlers (upval), u83 (val)
                local v1 = {}
                local v2 = NavigateBack
                v1[v2] = {
                    phase = "Bubble",
                    handler = InputHandlers.onRelease(function(a1) -- Line: 68; upvalues: u83 (upval)
                        u83()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v10
        ),
    })
    local v11 = {u23, u83, u7}
    v10 = React.useCallback(
        function() -- Line: 83; upvalues: u23 (val), u83 (val), u7 (val), u34 (val), u29 (val), u39 (val), u24 (val)
            if u23 then
                u83()
                return
            end

            u7.refresh()

            u34(
                u7.getSnapshot() or {}
            )

            u29(false)
            u39(nil)
            u24(true)
        end,
        v11
    )
    local v12 = {u7, u83}
    local v13 = React.useCallback(
        function(a1) -- Line: 96; upvalues: u7 (val), u83 (val), u39 (val); types: a1: string
            if u7.select(a1) then
                u83()
                return
            end

            u39("Could not save this location. Try again.")
        end,
        v12
    )
    v11 = React.useCallback(
        function() -- Line: 103; upvalues: u29 (val)
            u29(function(a1) -- Line: 104
                return not a1
            end)
        end,
        {}
    )
    local v14 = {u33, u11}
    v12 = React.useMemo(
        function() -- Line: 109; upvalues: PopForcePickerModel (upval), u33 (val), u11 (val)
            return PopForcePickerModel.buildRoster(u33, u11)
        end,
        v14
    )
    local v15 = PopForcePickerModel.getVisibleRoster(v12, u11, v3)

    if not v1 then
        return nil
    end

    return React.createElement(
        PopForcePickerView,
        {
            LayoutOrder = a1.LayoutOrder,
            compact = a1.compact,
            forcedPop = u11,
            rows = v15,
            hasMore = #v12 > 5,
            showAll = v3,
            isOpen = u23,
            errorText = v4,
            tokens = v5,
            anchorRef = v2,
            menuSize = Vector2.new(math.min(v5.Size.Size_1200 * 7, (math.max(1, v6.X - v5.Margin.Medium * 2))), (math.min(v7, (math.max(1, v6.Y - v5.Margin.Medium * 2))))),
            onCanvasSizeChanged = v8,
            focusRef = v9,
            onToggleMenu = v10,
            onClose = u83,
            onSelect = v13,
            onToggleShowAll = v11,
        }
    )
end)