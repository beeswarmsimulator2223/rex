-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useGameTileOverflowMenuFocusNavigation
-- Decompile time: 8.64 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("GameTile").Parent
local AppBlox = require(Parent.AppBlox)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local SharedFlags = require(Parent.SharedFlags)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local GetInputModeStore = Responsive.GetInputModeStore
local FFlagLuaAppFixExplicitFeedbackConsoleTelemetry = SharedFlags.FFlagLuaAppFixExplicitFeedbackConsoleTelemetry
local FFlagLuaAppGameTileOverflowMenuFocusTransferFix = SharedFlags.FFlagLuaAppGameTileOverflowMenuFocusTransferFix
local u37 = {}
u37[Enum.KeyCode.ButtonStart] = FocusNavigationEventNameEnum.OpenQuickMenu
local u40 = {}
u40[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u40[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), getOverflowMenuSignalStore (val)
    -- upvalues: FFlagLuaAppFixExplicitFeedbackConsoleTelemetry (val), ReactFocusNavigation (val), u37 (val), u40 (val)
    -- upvalues: GetInputModeStore (val), Responsive (val), GuiService (val)
    -- upvalues: FFlagLuaAppGameTileOverflowMenuFocusTransferFix (val)
    -- types: a1: string, a2: boolean?, a4: function?
    local u7, v1 = React.useState(nil)
    local u12 = React.useRef(false)
    local v2 = {a1, if not FFlagLuaAppFixExplicitFeedbackConsoleTelemetry then nil else a4}
    local v3, v4 = React.useMemo(
        function()
            -- Line: 41
            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), getOverflowMenuSignalStore (upval)
            -- upvalues: a1 (val), FFlagLuaAppFixExplicitFeedbackConsoleTelemetry (upval), a4 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.OpenQuickMenu] = {
                handler = InputHandlers.onRelease(function()
                    -- Line: 44
                    -- upvalues: getOverflowMenuSignalStore (upval), a1 (upval)
                    -- upvalues: FFlagLuaAppFixExplicitFeedbackConsoleTelemetry (upval), a4 (upval)
                    getOverflowMenuSignalStore().openMenu(a1)

                    if FFlagLuaAppFixExplicitFeedbackConsoleTelemetry and a4 then
                        a4(false)
                    end
                end),
            }
            local v2 = {}
            v2[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function()
                    -- Line: 54
                    -- upvalues: getOverflowMenuSignalStore (upval), a1 (upval)
                    -- upvalues: FFlagLuaAppFixExplicitFeedbackConsoleTelemetry (upval), a4 (upval)
                    getOverflowMenuSignalStore().closeMenu(a1)

                    if FFlagLuaAppFixExplicitFeedbackConsoleTelemetry and a4 then
                        a4(true)
                    end
                end),
            }

            return v1, v2
        end,
        v2
    )
    v2 = ReactFocusNavigation.useEventMap(u37)
    local v5 = ReactFocusNavigation.useEventMap(u40)
    local u40_2 = ReactFocusNavigation.useEventHandlerMap(v3, v2)
    local u45 = ReactFocusNavigation.useEventHandlerMap(v4, v5)
    local v6 = {u40_2, a3}

    React.useEffect(
        function() -- Line: 71; upvalues: u40_2 (val), a3 (val)
            if u40_2 and a3 then
                u40_2(a3.current)
            end
        end,
        v6
    )

    v6 = {u45, u7}
    React.useEffect(
        function() -- Line: 77; upvalues: u45 (val), u7 (val)
            if u45 then
                u45(u7)
            end
        end,
        v6
    )

    v6 = {u7}
    React.useEffect(
        function()
            -- Line: 84
            -- upvalues: GetInputModeStore (upval), Responsive (upval), a2 (val), u7 (val), GuiService (upval)
            if (GetInputModeStore(false).getLastInputType(false))
                    == Responsive.Input.Directional
                and a2
                and u7 then
                GuiService:Select(u7)
            end
        end,
        v6
    )

    local u72 = React.useRef(a2)
    local v7 = {a2, a1, a3, if not FFlagLuaAppGameTileOverflowMenuFocusTransferFix then nil else u7}

    React.useEffect(
        function()
            -- Line: 93
            -- upvalues: u72 (val), a2 (val), u12 (val), getOverflowMenuSignalStore (upval), a1 (val)
            -- upvalues: GuiService (upval), FFlagLuaAppGameTileOverflowMenuFocusTransferFix (upval), u7 (val), a3 (val)
            if u72.current ~= a2 then
                u72.current = a2

                if not a2 and not u12.current then
                    local v1 = getOverflowMenuSignalStore()

                    if not v1.getIsMenuOpen(a1) then
                        v1.closeMenu(a1)
                        return
                    end

                    local SelectedCoreObject = GuiService.SelectedCoreObject
                    local v2 = FFlagLuaAppGameTileOverflowMenuFocusTransferFix
                        and u7 and SelectedCoreObject and SelectedCoreObject:IsDescendantOf(u7)

                    if a3
                        and a3.current
                        and SelectedCoreObject
                        and not SelectedCoreObject:IsDescendantOf(a3.current)
                        and (if not FFlagLuaAppGameTileOverflowMenuFocusTransferFix then true else not v2) then
                        v1.closeMenu(a1)
                    end
                end
            end
        end,
        v7
    )

    v7 = {u7, a1}
    local u102 = React.useCallback(
        function()
            -- Line: 128
            -- upvalues: u7 (val), GuiService (upval), u12 (val), getOverflowMenuSignalStore (upval), a1 (val)
            if u7
                and GuiService.SelectedCoreObject
                and GuiService.SelectedCoreObject:IsDescendantOf(u7) then
                u12.current = true
                return
            end

            if u12.current ~= false then
                u12.current = false
                getOverflowMenuSignalStore().closeMenu(a1)
            end
        end,
        v7
    )
    local v8 = {u102}

    React.useLayoutEffect(
        function() -- Line: 139; upvalues: GuiService (upval), u102 (val)
            local u8 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(u102)
            u102()

            return function() -- Line: 143; upvalues: u8 (val)
                if u8 then
                    u8:Disconnect()
                end
            end
        end,
        v8
    )

    return v1
end