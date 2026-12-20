-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.CapturePermissionsPrompt
-- Decompile time: 4.15 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local Text = Foundation.Text
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useScreenSize = RobloxAppHooks.useScreenSize
local PermissionPromptFinished = require(Parent_2.Thunks.PermissionPromptFinished)

return function(a1)
    -- Line: 26
    -- upvalues: useDispatch (val), useLocalization (val), useScreenSize (val), React (val)
    -- upvalues: PermissionPromptFinished (val), ButtonType (val), Text (val), InteractiveAlert (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = useLocalization({
        allowAccessToCapturesTitle = "Feature.Captures.Title.AllowAccessToCaptures",
        allowAccessToCapturesBody = "Feature.Captures.Body.AllowAccessToCaptures",
        allow = "Feature.Captures.Action.Allow",
        dontAllow = "Feature.Captures.Action.DontAllow",
    })
    local v1 = useScreenSize()
    local useCallback = React.useCallback
    local v2 = {a1.promptId}
    local u13 = useCallback(
        function() -- Line: 37; upvalues: u2 (val), PermissionPromptFinished (upval), a1 (val)
            u2(PermissionPromptFinished(a1.promptId, true))
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.promptId}
    local u19 = useCallback_2(
        function() -- Line: 43; upvalues: u2 (val), PermissionPromptFinished (upval), a1 (val)
            u2(PermissionPromptFinished(a1.promptId, false))
        end,
        v3
    )

    return React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            buttonStackInfo = React.useMemo(
                function() -- Line: 49; upvalues: ButtonType (upval), u13 (val), u5 (val), u19 (val)
                    return {
                        buttons = {
                            {
                                isDefaultChild = false,
                                buttonType = ButtonType.PrimarySystem,
                                props = {onActivated = u13, text = u5.allow},
                            },
                            {
                                isDefaultChild = true,
                                props = {onActivated = u19, text = u5.dontAllow},
                            },
                        },
                    }
                end,
                {u13, u19}
            ),
            middleContent = React.useCallback(
                function() -- Line: 71; upvalues: React (upval), Text (upval), u5 (val)
                    return React.createElement(
                        Text,
                        {
                            tag = "size-full-1200 text-align-x-center text-body-large text-wrap",
                            Text = u5.allowAccessToCapturesBody,
                        }
                    )
                end,
                {}
            ),
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = v1,
            title = u5.allowAccessToCapturesTitle,
        }
    )
end