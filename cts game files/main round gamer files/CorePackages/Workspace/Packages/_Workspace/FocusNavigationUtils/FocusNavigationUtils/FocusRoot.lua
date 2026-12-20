-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.FocusRoot
-- Decompile time: 9.91 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useFocusRoot = require(script.Parent.useFocusRoot)
local BaseFocusRoot = require(FocusNavigationUtils.BaseFocusRoot)
local FFlagFocusRootUseHooks = require(script.Parent.FFlagFocusRootUseHooks)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)

local useFocusNavigableSurfaceRegistryConnection = require(FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection)
local useAutoFocus = require(FocusNavigationUtils.useAutoFocus)
local useDescendantHasFocus = require(FocusNavigationUtils.useDescendantHasFocus)
local useLastInputMode = require(FocusNavigationUtils.useLastInputMode)
local u48 = {BackgroundTransparency = 1, SelectionGroup = true}
u48.Size = UDim2.fromScale(1, 1)
local u53 = {}
local u54 = {
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
}

local function useWrappedFrameProps(a1, a2, a3)
    -- Line: 43
    -- upvalues: React (val), u53 (val), Cryo (val), u54 (val), u48 (val)
    -- types: a1: boolean?
    return React.useMemo(
        function()
            -- Line: 45
            -- upvalues: a2 (val), u53 (upval), a1 (val), Cryo (upval), u54 (upval), u48 (upval), a3 (val)
            local v1 = a2 or u53

            if a1 then
                v1 = Cryo.Dictionary.join(u54, v1)
            end

            return Cryo.Dictionary.join(
                u48,
                v1,
                {ref = a3}
            )
        end,
        {a1, a2, a3}
    )
end

return function(a1)
    -- Line: 74
    -- upvalues: FFlagFocusRootUseHooks (val), useFocusRoot (val), React (val), BaseFocusRoot (val), u53 (val)
    -- upvalues: ReactFocusNavigation (val), useFocusNavigableSurfaceRegistryConnection (val)
    -- upvalues: useDescendantHasFocus (val), useAutoFocus (val), useLastInputMode (val), GuiService (val), Cryo (val)
    -- upvalues: u54 (val), u48 (val)
    if FFlagFocusRootUseHooks then
        return React.createElement(
            BaseFocusRoot,
            {
                ref = useFocusRoot(a1),
                isIsolated = a1.isIsolated,
                frameProps = a1.frameProps,
            },
            a1.children
        )
    end

    local v1, v2 = React.useState(if not a1.frameProps then nil else if not a1.frameProps.ref then nil else a1.frameProps.ref.current)
    local u29 = v1
    v2 = ReactFocusNavigation.useEventMap(a1.eventMap or u53, v2)
    local v3 = ReactFocusNavigation.useEventHandlerMap(a1.eventHandlers or u53, v2)
    local isFocusable = if a1.isFocusable ~= nil then a1.isFocusable else true
    local shouldRestoreFocus = if a1.shouldRestoreFocus ~= nil then a1.shouldRestoreFocus else true
    local v4 = ReactFocusNavigation.useMostRecentFocusBehavior(v3)
    local u69 = if not shouldRestoreFocus then v3 else v4

    useFocusNavigableSurfaceRegistryConnection(u29, a1.surfaceIdentifier, isFocusable)

    local v5 = useDescendantHasFocus(u29)
    local u92 = useAutoFocus(
        {u29},
        0.1
    )
    local v6 = useLastInputMode() == "Focus"
    local isAutoFocusRoot = a1.isAutoFocusRoot

    if isAutoFocusRoot then
        isAutoFocusRoot = isFocusable

        if isAutoFocusRoot then
            isAutoFocusRoot = v6

            if isAutoFocusRoot then
                isAutoFocusRoot = u29

                if isAutoFocusRoot then
                    isAutoFocusRoot = not v5
                end
            end
        end
    end

    local v7 = {isAutoFocusRoot, u92}
    React.useEffect(
        function() -- Line: 113; upvalues: isAutoFocusRoot (val), u92 (val)
            local u4 = nil

            if isAutoFocusRoot then
                u4 = u92()
            end

            return function() -- Line: 118; upvalues: u4 (ref)
                if u4 then
                    u4.cancel()
                end
            end
        end,
        v7
    )

    local u121 = React.useRef(u29)
    local v8 = {u29}

    React.useEffect(
        function() -- Line: 126; upvalues: u29 (ref), u121 (val)
            if u29 then
                u121.current = u29
            end
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 132; upvalues: u121 (val), GuiService (upval)
            return function() -- Line: 133; upvalues: u121 (upval), GuiService (upval)
                if not u121.current then
                    return
                end

                local SelectedCoreObject = GuiService.SelectedCoreObject

                if not SelectedCoreObject then
                    return
                end

                if SelectedCoreObject:IsDescendantOf(u121.current)
                    or not SelectedCoreObject:IsDescendantOf(game) then
                    GuiService.SelectedCoreObject = nil
                end
            end
        end,
        {}
    )

    local isIsolated = a1.isIsolated
    local frameProps = a1.frameProps

    return (React.createElement(
        "Frame",
        React.useMemo(
            function()
                -- Line: 45
                -- upvalues: frameProps (val), u53 (upval), isIsolated (val), Cryo (upval), u54 (upval), u48 (upval)
                -- upvalues: u69 (val)
                local v1 = frameProps or u53

                if isIsolated then
                    v1 = Cryo.Dictionary.join(u54, v1)
                end

                return Cryo.Dictionary.join(
                    u48,
                    v1,
                    {ref = u69}
                )
            end,
            {isIsolated, frameProps, u69}
        ),
        a1.children
    ))
end