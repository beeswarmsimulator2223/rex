-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Common.InputDialog.useInputDialogViewModel
-- Decompile time: 4.01 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local countChars = require(AppChat.Utils.countChars)
local isOverLength = require(AppChat.Utils.isOverLength)

require(script.Parent.InputDialogView)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u34 = {}
u34[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u34[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 41
    -- upvalues: React (val), countChars (val), isOverLength (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u34 (val)
    -- types: a1: table
    local u5, v1 = React.useState(a1.inputText or "")
    local maxCharacters = a1.maxCharacters
    local v2 = countChars(u5)
    local u15 = isOverLength(u5, maxCharacters, a1.maxUtf16Units)
    local isLoading = a1.isLoading
    local onModalClose = a1.onModalClose
    local onActivated = a1.onActivated
    local v3 = {onModalClose, isLoading}
    local u25 = React.useCallback(
        function() -- Line: 52; upvalues: isLoading (val), onModalClose (val)
            if not isLoading and onModalClose then
                onModalClose()
            end
        end,
        v3
    )
    local v4 = {onActivated, onModalClose, u5, u15, isLoading}
    local v5 = React.useCallback(
        function() -- Line: 58; upvalues: u15 (val), isLoading (val), onActivated (val), u5 (val), onModalClose (val)
            if not u15 and not isLoading then
                if not (onActivated and onActivated({InputBox = u5})) and onModalClose then
                    onModalClose()
                end
            end
        end,
        v4
    )
    local v6 = {u25}
    v4 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u34,
        eventHandlers = React.useMemo(
            function() -- Line: 68; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u25 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 71; upvalues: u25 (upval)
                        u25()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v6
        ),
    })

    return {
        titleText = a1.titleText,
        cancelText = a1.cancelText,
        confirmText = a1.confirmText,
        placeholderText = a1.placeholderText,
        warningText = a1.warningText,
        text = u5,
        counterText = ("%*/%*"):format(v2, maxCharacters),
        isOverLimit = u15,
        isLoading = isLoading,
        onTextChanged = v1,
        onConfirm = v5,
        onCancel = u25,
        dialogRef = v4,
    }
end