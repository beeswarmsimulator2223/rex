-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.ValidationErrorModal
-- Decompile time: 3.17 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local Overlay = UIBlox.App.Dialog.Overlay
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u28 = UIBlox.App.ImageSet.Images["icons/controls/keys/xboxA"]
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local useIsGamepad = RoactUtils.Hooks.useIsGamepad
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local React = require(CorePackages.Packages.React)
local Parent = script.Parent.Parent
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local FFlagUseSignalsForPublishAssetPrompt = require(Parent.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStore = if not FFlagUseSignalsForPublishAssetPrompt then
    nil
else
    require(Parent.Stores.GetIECPublishPromptStore)

return function(a1)
    -- Line: 34
    -- upvalues: useIsGamepad (val), FFlagUseSignalsForPublishAssetPrompt (val), useDispatch (val)
    -- upvalues: GetIECPublishPromptStore (val), CloseOpenPrompt (val), React (val), Overlay (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val), RobloxTranslator (val), u28 (val)
    -- types: a1: table
    local v1 = useIsGamepad()
    local u7 = nil

    if not FFlagUseSignalsForPublishAssetPrompt then
        u7 = useDispatch()
    end

    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1)}
    local v3 = {
        Overlay = React.createElement(
            Overlay,
            {showGradient = false, ZIndex = 3}
        ),
    }
    local createElement_2 = React.createElement
    local v4 = {BackgroundTransparency = 1, ZIndex = 4, Size = UDim2.fromScale(1, 1)}
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {
        title = "Something Went Wrong",
        bodyText = "Your creation could not be created due to an error. A report has been sent to the developer of this experience.",
        screenSize = a1.screenSize,
    }
    local v7 = {}
    local v8 = {}
    local v9 = {buttonType = ButtonType.PrimarySystem}
    local v10 = {
        onActivated = function()
            -- Line: 41
            -- upvalues: FFlagUseSignalsForPublishAssetPrompt (upval), GetIECPublishPromptStore (upval), u7 (ref)
            -- upvalues: CloseOpenPrompt (upval)
            if FFlagUseSignalsForPublishAssetPrompt then
                GetIECPublishPromptStore(false).closeOpenPrompt()
                return
            end

            u7(CloseOpenPrompt())
        end,
        text = RobloxTranslator:FormatByKey("InGame.CommonUI.Button.Ok"),
    }
    v10.inputIcon = v1 and u28 or nil
    v9.props = v10
    v8[1] = v9
    v7.buttons = v8
    v6.buttonStackInfo = v7
    v5.InteractiveAlert = createElement_3(InteractiveAlert, v6)
    v3.InteractiveAlertWrapper = createElement_2("Frame", v4, v5)

    return (createElement("Frame", v2, v3))
end