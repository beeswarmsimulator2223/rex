-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiSheet
-- Decompile time: 6.30 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local FFlagPromptsVideoSheetSupport = (require(Parent.SharedFlags)).FFlagPromptsVideoSheetSupport
local Sheet = Foundation.Sheet
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u29 = {}
u29[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u29[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return React.memo(function(a1)
    -- Line: 56
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u29 (val), Sheet (val), FFlagPromptsVideoSheetSupport (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local u9 = React.useRef(false)
    local useEffect = React.useEffect
    local v2 = {a1.isOpen}

    useEffect(
        function() -- Line: 64; upvalues: a1 (val), u9 (val), u5 (val)
            if a1.isOpen ~= false then
                u9.current = false
            end

            u5(false)
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {a1.onClose}
    local u21 = useCallback(
        function() -- Line: 71; upvalues: u9 (val), u5 (val), a1 (val)
            if u9.current then
                return
            end

            u9.current = true
            u5(true)

            if a1.onClose then
                a1.onClose()
            end
        end,
        v2
    )
    local v3 = false

    if a1.isOpen ~= false then
        v3 = not v1
    end

    local v4 = {u21}
    local v5 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        isFocusable = v3,
        eventMap = u29,
        eventHandlers = React.useMemo(
            function() -- Line: 83; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u21 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 86; upvalues: u21 (upval)
                        u21()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v4
        ),
    })
    v4 = if not a1.onSnapPointChanged then
        nil
    else
        function(a1_2, a2) -- Line: 103; upvalues: a1 (val); types: a1_2: number, a2: number
            a1.onSnapPointChanged(
                nil,
                nil,
                {snapPoint = a1_2, snapPointIndex = a2}
            )
        end
    local createElement = React.createElement
    local Root = Sheet.Root
    local v6 = {
        ref = v5,
        isOpen = v3,
        preferCenterSheet = a1.preferCenterSheet,
        size = a1.size,
        onClose = u21,
        centerSheetHeight = a1.centerSheetHeight,
        snapPoints = a1.snapPoints,
        defaultSnapPointIndex = a1.defaultSnapPointIndex,
        onSnapPointChanged = v4,
        testId = a1.testId,
    }
    local v7 = {
        Header = if a1.headerComponent then
            React.createElement(
                Sheet.Header,
                {hasCloseAffordance = a1.headerHasCloseAffordance == true},
                {Content = a1.headerComponent}
            )
        else
            if not FFlagPromptsVideoSheetSupport or not a1.headerHasCloseAffordance then
                nil
            else
                React.createElement(
                    Sheet.Header,
                    {hasCloseAffordance = a1.headerHasCloseAffordance == true},
                    {Content = a1.headerComponent}
                ),
    }
    v7.FullBleed = if not a1.fullBleedComponent then
        nil
    else
        React.createElement(
            Sheet.FullBleed,
            nil,
            {Content = a1.fullBleedComponent}
        )
    v7.Content = if not a1.contentComponents then
        nil
    else
        React.createElement(
            Sheet.Content,
            {
                isContentFullBleed = a1.contentIsFullBleed,
                isReversed = a1.contentIsReversed,
            },
            a1.contentComponents
        )
    v7.Actions = if not a1.actionComponents then
        nil
    else
        React.createElement(Sheet.Actions, nil, a1.actionComponents)

    return createElement(Root, v6, v7)
end)