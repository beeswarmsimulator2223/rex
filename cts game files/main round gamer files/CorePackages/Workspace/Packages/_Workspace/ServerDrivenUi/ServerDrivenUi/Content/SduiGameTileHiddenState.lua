-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiGameTileHiddenState
-- Decompile time: 6.14 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local FFlagLuaAppNotInterestedTileFeedbackButton = require(Parent.SharedFlags).FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagLuaAppNotInterestedMobileSnackbar = (require(Parent.SharedFlags)).FFlagLuaAppNotInterestedMobileSnackbar

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: React (val), useFocusGuiObject (val), FFlagLuaAppNotInterestedMobileSnackbar (val), Signals (val)
    -- upvalues: Display (val), Responsive (val), SignalsReact (val), GuiService (val), getSduiComponentWrapper (val)
    -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (val), View (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u6 = useFocusGuiObject()
    local v1 = nil

    if FFlagLuaAppNotInterestedMobileSnackbar then
        v1 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 50; upvalues: Signals (upval), Display (upval), Responsive (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 51
                        -- upvalues: Display (upval), Responsive (upval)
                        return Responsive.getIsCompactTouch(Display.GetDisplayStore(a1).getViewportSize(a1), (Responsive.GetInputModeStore(a1).getPreferredInputType(a1)))
                    end)
                end,
                {}
            ))
        )
    end

    local useCallback = React.useCallback
    local v2 = {u6, a1.onUndoActivated, a1.parentRef}
    local v3 = useCallback(
        function() -- Line: 61; upvalues: a1 (val), GuiService (upval), u4 (val), u6 (val)
            if not a1.onUndoActivated then
                return
            end

            local v1 = GuiService.SelectedCoreObject == u4.current
            a1.onUndoActivated()

            if v1 then
                task.defer(function() -- Line: 71; upvalues: a1 (upval), u6 (upval)
                    local current = if not a1.parentRef then nil else a1.parentRef.current

                    if current then
                        u6(current)
                    end
                end)
            end
        end,
        v2
    )
    local v4 = if not a1.undoButtonComponent or not a1.onUndoActivated then
        nil
    else
        React.createElement(
            getSduiComponentWrapper(a1.undoButtonComponent),
            {
                debugName = "SduiGameTileHiddenState.UndoButton",
                componentConfig = a1.undoButtonComponent,
                extraLocalProps = {testId = "--sdui-game-tile-undo", buttonRef = u4, onActivated = v3},
                sduiContext = a1.sduiContext,
            }
        )
    v2 = if not FFlagLuaAppNotInterestedTileFeedbackButton
        or not a1.canGiveFeedback
            or not a1.feedbackButtonComponent or not a1.onFeedbackActivated then
        nil
    else
        React.createElement(
            getSduiComponentWrapper(a1.feedbackButtonComponent),
            {
                debugName = "SduiGameTileHiddenState.GiveFeedbackButton",
                componentConfig = a1.feedbackButtonComponent,
                extraLocalProps = {testId = "--sdui-game-tile-give-feedback", onActivated = a1.onFeedbackActivated},
                sduiContext = a1.sduiContext,
            }
        )
    local createElement_3 = React.createElement
    local v5 = {
        tag = a1.containerTag
            or "col align-x-center align-y-center gap-small size-full padding-medium radius-medium bg-surface-100",
    }
    local v6 = {
        Message = if not FFlagLuaAppNotInterestedMobileSnackbar then
            a1.messageComponent
        else
            if not v1 then a1.messageComponent else nil,
        UndoButton = v4,
    }
    v6.GiveFeedbackButton = if not FFlagLuaAppNotInterestedTileFeedbackButton then nil else v2

    return createElement_3(View, v5, v6)
end)