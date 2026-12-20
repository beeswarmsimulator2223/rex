-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useFocusRoot
-- Decompile time: 4.77 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

require(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum)

local useFocusNavigableSurfaceRegistryConnection = require(FocusNavigationUtils.useFocusNavigableSurfaceRegistryConnection)
local useAutoFocus = require(FocusNavigationUtils.useAutoFocus)
local useDescendantHasFocus = require(FocusNavigationUtils.useDescendantHasFocus)
local useLastInputMode = require(FocusNavigationUtils.useLastInputMode)
local u32 = {}

return function(a1)
    -- Line: 44
    -- upvalues: React (val), u32 (val), ReactFocusNavigation (val), useFocusNavigableSurfaceRegistryConnection (val)
    -- upvalues: useDescendantHasFocus (val), useAutoFocus (val), useLastInputMode (val), GuiService (val)
    -- types: a1: table
    local v1, v2 = React.useState(nil)
    local u9 = v1
    v2 = ReactFocusNavigation.useEventMap(a1.eventMap or u32, v2)
    local v3 = ReactFocusNavigation.useEventHandlerMap(a1.eventHandlers or u32, v2)
    local isFocusable = if a1.isFocusable ~= nil then a1.isFocusable else true
    local shouldRestoreFocus = if a1.shouldRestoreFocus ~= nil then a1.shouldRestoreFocus else true
    local v4 = ReactFocusNavigation.useMostRecentFocusBehavior(v3)

    useFocusNavigableSurfaceRegistryConnection(u9, a1.surfaceIdentifier, isFocusable)

    local v5 = useDescendantHasFocus(u9)
    local u70 = useAutoFocus(
        {u9},
        0.1
    )
    local v6 = useLastInputMode() == "Focus"
    local isAutoFocusRoot = a1.isAutoFocusRoot

    if isAutoFocusRoot then
        isAutoFocusRoot = isFocusable

        if isAutoFocusRoot then
            isAutoFocusRoot = v6

            if isAutoFocusRoot then
                isAutoFocusRoot = u9

                if isAutoFocusRoot then
                    isAutoFocusRoot = not v5
                end
            end
        end
    end

    local v7 = {isAutoFocusRoot, u70}
    React.useEffect(
        function() -- Line: 73; upvalues: isAutoFocusRoot (val), u70 (val)
            local u4 = nil

            if isAutoFocusRoot then
                u4 = u70()
            end

            return function() -- Line: 78; upvalues: u4 (ref)
                if u4 then
                    u4.cancel()
                end
            end
        end,
        v7
    )

    local u99 = React.useRef(u9)
    local v8 = {u9}

    React.useEffect(
        function() -- Line: 86; upvalues: u9 (ref), u99 (val)
            if u9 then
                u99.current = u9
            end
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 92; upvalues: u99 (val), GuiService (upval)
            return function() -- Line: 93; upvalues: u99 (upval), GuiService (upval)
                if not u99.current then
                    return
                end

                local SelectedCoreObject = GuiService.SelectedCoreObject

                if not SelectedCoreObject then
                    return
                end

                if SelectedCoreObject:IsDescendantOf(u99.current)
                    or not SelectedCoreObject:IsDescendantOf(game) then
                    GuiService.SelectedCoreObject = nil
                end
            end
        end,
        {}
    )

    return if not shouldRestoreFocus then v3 else v4
end