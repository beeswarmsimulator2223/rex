-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.ShareCapturePrompt
-- Decompile time: 9.86 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local View = Foundation.View
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local usePinInputStateWhileOpen = require(Parent_2.Hooks.usePinInputStateWhileOpen)
local useScreenSize = RobloxAppHooks.useScreenSize
local CapturePromptItem = require(Parent_2.Components.CaptureService.CapturePromptItem)
local EventNames = require(Parent_2.Analytics.EventNames)
local ShareCapturePromptFinished = require(Parent_2.Thunks.ShareCapturePromptFinished)

require(Parent_2.Types)

local FFlagCapturePermissionsPromptFreeMouse = require(Parent_2.Flags.FFlagCapturePermissionsPromptFreeMouse)

return function(a1)
    -- Line: 40
    -- upvalues: useAnalytics (val), useDispatch (val), useScreenSize (val), React (val), useLocalization (val)
    -- upvalues: usePinInputStateWhileOpen (val), FFlagCapturePermissionsPromptFreeMouse (val), EventNames (val)
    -- upvalues: ShareCapturePromptFinished (val), ButtonType (val), View (val), CapturePromptItem (val)
    -- upvalues: InteractiveAlert (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local u6 = useScreenSize()
    local u13, u14 = React.useState(Vector2.new(0, 0))
    local u21, u22 = React.useState(Vector2.new(0, 0))
    local v1, u30 = React.useState(Vector2.new(0, 0))
    local content = a1.promptData.content
    local isU13LocalSavePrompt = a1.promptData.isU13LocalSavePrompt
    local enableInputDelayed = if a1.enableInputDelayed == nil then true else a1.enableInputDelayed
    local u49 = false

    if typeof(content) == "Content" then
        u49 = false

        if content.Object ~= nil then
            u49 = content.Object:IsA("VideoCapture")
        end
    end

    local u52 = useLocalization({
        no = "Feature.Captures.Action.NoThanks",
        saveBodyText = "Feature.Captures.Body.SaveCapturesPrompt",
        saveTitle = "Feature.Captures.Title.SaveCapturesPrompt",
        saveYes = "Feature.Captures.Action.Save",
        shareBodyText = "Feature.Captures.Body.ShareCapturePrompt",
        shareTitle = "Feature.Captures.Title.ShareCapturePrompt",
        shareYes = "Feature.Captures.Action.Share",
    })
    local saveBodyText = if not isU13LocalSavePrompt then u52.shareBodyText else u52.saveBodyText
    local saveTitle = if not isU13LocalSavePrompt then u52.shareTitle else u52.saveTitle
    local saveYes = if not isU13LocalSavePrompt then u52.shareYes else u52.saveYes

    usePinInputStateWhileOpen(FFlagCapturePermissionsPromptFreeMouse)

    local useEffect = React.useEffect
    local v2 = {u2.fireEvent, isU13LocalSavePrompt, u49}

    useEffect(
        function() -- Line: 71; upvalues: isU13LocalSavePrompt (val), u2 (val), EventNames (upval), u49 (val)
            if not isU13LocalSavePrompt then
                u2.fireEvent(EventNames.ShareCapturePromptViewed)

                if u49 then
                    u2.fireEvent(EventNames.ShareCapturePromptVideoPrompted)
                end
            end
        end,
        v2
    )

    v2 = {u14}
    local v3 = React.useCallback(
        function(a1) -- Line: 80; upvalues: u14 (val); types: a1: userdata
            u14(a1.AbsoluteSize)
        end,
        v2
    )
    local v4 = {u22}
    local u107 = React.useCallback(
        function(a1) -- Line: 84; upvalues: u22 (val); types: a1: userdata
            u22(a1.AbsoluteSize)
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v5 = {u2.fireEvent, u4, isU13LocalSavePrompt, u49, a1.promptData, a1.promptId}
    local u128 = useCallback_3(
        function()
            -- Line: 89
            -- upvalues: isU13LocalSavePrompt (val), u2 (val), EventNames (upval), u49 (val), u4 (val)
            -- upvalues: ShareCapturePromptFinished (upval), a1 (val)
            if not isU13LocalSavePrompt then
                u2.fireEvent(EventNames.ShareCapturePromptAccepted)

                if u49 then
                    u2.fireEvent(EventNames.ShareCapturePromptVideoAccepted)
                end
            end

            u4(ShareCapturePromptFinished(a1.promptId, a1.promptData, true))
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {u2.fireEvent, u4, isU13LocalSavePrompt, u49, a1.promptData, a1.promptId}
    local u139 = useCallback_4(
        function()
            -- Line: 103
            -- upvalues: isU13LocalSavePrompt (val), u2 (val), EventNames (upval), u49 (val), u4 (val)
            -- upvalues: ShareCapturePromptFinished (upval), a1 (val)
            if not isU13LocalSavePrompt then
                u2.fireEvent(EventNames.ShareCapturePromptRejected)

                if u49 then
                    u2.fireEvent(EventNames.ShareCapturePromptVideoRejected)
                end
            end

            u4(ShareCapturePromptFinished(a1.promptId, a1.promptData, false))
        end,
        v6
    )

    return React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            bodyText = saveBodyText,
            buttonStackInfo = React.useMemo(
                function()
                    -- Line: 120
                    -- upvalues: u139 (val), u52 (val), ButtonType (upval), enableInputDelayed (val), u128 (val)
                    -- upvalues: saveYes (val)
                    return {
                        buttons = {
                            {
                                isDefaultChild = true,
                                props = {onActivated = u139, text = u52.no},
                            },
                            {
                                isDefaultChild = false,
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    delayInputSeconds = 2,
                                    enableInputDelayed = enableInputDelayed,
                                    isDelayedInput = enableInputDelayed,
                                    onActivated = u128,
                                    text = saveYes,
                                },
                            },
                        },
                    }
                end,
                {enableInputDelayed, u52, u128, u139, saveYes}
            ),
            middleContent = React.useCallback(
                function()
                    -- Line: 146
                    -- upvalues: u13 (val), u21 (val), u6 (val), React (upval), View (upval), u107 (val)
                    -- upvalues: CapturePromptItem (upval), content (val)
                    return React.createElement(
                        View,
                        {
                            Size = UDim2.new(1, 0, 0, 200),
                            sizeConstraint = {
                                MaxSize = Vector2.new((1 / 0), u6.Y - 80 - (u13.Y - u21.Y)),
                            },
                            onAbsoluteSizeChanged = u107,
                        },
                        {
                            CapturePromptItem = React.createElement(
                                CapturePromptItem,
                                {
                                    isSelected = true,
                                    showCheckbox = false,
                                    content = content,
                                    updateSelected = function() -- Line: 161
                                    end,
                                }
                            ),
                        }
                    )
                end,
                {
                    u13,
                    content,
                    u21,
                    React.useCallback(
                        function(a1) -- Line: 116; upvalues: u30 (val)
                            u30(a1.Resolution)
                        end,
                        {u30}
                    ),
                    v1,
                }
            ),
            onAbsoluteSizeChanged = v3,
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = u6,
            title = saveTitle,
        }
    )
end