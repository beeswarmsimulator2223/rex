-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.ResultModal
-- Decompile time: 6.08 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local UserInputService = game:GetService("UserInputService")
local UIBlox = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u42 = UIBlox.App.ImageSet.Images["icons/controls/keys/xboxA"]
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local InputType = require(CorePackages.Workspace.Packages.InputType)
local getInputGroup = require(CorePackages.Workspace.Packages.InputType).getInputGroup
local Parent = script.Parent.Parent
local CloseResultModal = require(Parent.Thunks.CloseResultModal)
local PromptCreatePlatformContentResult = if not game:GetEngineFeature("EnableImagePublish") then
    Enum.PromptPublishAssetResult
else
    Enum.PromptCreatePlatformContentResult
local v1 = Roact.PureComponent:extend("ResultModal")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    resultModalType = t.enum(PromptCreatePlatformContentResult),
    closeResultModal = t.callback,
})

local function isGamepadInput(a1) -- Line: 46; upvalues: getInputGroup (val), InputType (val)
    return getInputGroup(a1) == InputType.InputTypeConstants.Gamepad
end

function v1.init(a1) -- Line: 51; upvalues: UserInputService (val), getInputGroup (val), InputType (val)
    a1:setState({
        isGamepad = (getInputGroup((UserInputService:GetLastInputType()))) == InputType.InputTypeConstants.Gamepad,
    })
end

function v1.getLocalizedStringForResultPrompt(a1, a2)
    -- Line: 57
    -- upvalues: PromptCreatePlatformContentResult (val), RobloxTranslator (val)
    if a2 == PromptCreatePlatformContentResult.Success then
        return RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.PublishSuccessMessage")
    end

    if a2 == PromptCreatePlatformContentResult.UploadFailed then
        return RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.PublishFailed")
    end

    if a2 == PromptCreatePlatformContentResult.NoUserInput then
        return RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.NoUserInput")
    end

    return RobloxTranslator:FormatByKey(
        "CoreScripts.PublishAssetPrompt.UndefinedError",
        {RESULT_TYPE = tostring(a2)}
    )
end

function v1.getLocalizedTitleForResultPrompt(a1, a2)
    -- Line: 72
    -- upvalues: PromptCreatePlatformContentResult (val), RobloxTranslator (val)
    if a2 == PromptCreatePlatformContentResult.Success then
        return RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.PublishSuccessTitle")
    end

    return RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.PublishFailedTitle")
end

function v1.render(a1)
    -- Line: 80
    -- upvalues: Roact (val), InteractiveAlert (val), ButtonType (val), RobloxTranslator (val), u42 (val)
    local createElement = Roact.createElement
    local v1 = {title = a1:getLocalizedTitleForResultPrompt(a1.props.resultModalType)}
    v1.bodyText = a1:getLocalizedStringForResultPrompt(a1.props.resultModalType)
    v1.screenSize = a1.props.screenSize
    local v2 = {}
    local v3 = {}
    local v4 = {buttonType = ButtonType.PrimarySystem}
    local v5 = {
        onActivated = a1.props.closeResultModal,
        text = RobloxTranslator:FormatByKey("CoreScripts.PublishAssetPrompt.ResultModalOk"),
    }
    v5.inputIcon = a1.state.isGamepad and u42 or nil
    v4.props = v5
    v3[1] = v4
    v2.buttons = v3
    v1.buttonStackInfo = v2

    return createElement(InteractiveAlert, v1)
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 114
        return {
            resultModalType = a1.getResultModalType(a2),
            closeResultModal = a1.closeResultModal,
        }
    end)(v1))
end

return (RoactRodux.connect(
    function(a1) -- Line: 100
        return {resultModalType = a1.promptRequest.resultModalType}
    end,
    function(a1) -- Line: 106; upvalues: CloseResultModal (val)
        return {
            closeResultModal = function() -- Line: 108; upvalues: a1 (val), CloseResultModal (upval)
                return a1(CloseResultModal)
            end,
        }
    end
)(v1))