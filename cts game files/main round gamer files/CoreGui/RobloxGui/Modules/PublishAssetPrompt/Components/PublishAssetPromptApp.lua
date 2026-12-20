-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAssetPromptApp
-- Decompile time: 8.25 ms

local CorePackages = game:GetService("CorePackages")
local PublishAssetPrompt = script:FindFirstAncestor("PublishAssetPrompt")
local FFlagUseSignalsForPublishAssetPrompt = require(PublishAssetPrompt.Flags.FFlagUseSignalsForPublishAssetPrompt)
local connectIECPromptWrapper = require(PublishAssetPrompt.connectIECPromptWrapper)
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local t = require(CorePackages.Packages.t)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local InputType = require(CorePackages.Workspace.Packages.InputType)
local getInputGroup = require(CorePackages.Workspace.Packages.InputType).getInputGroup
local Parent = script.Parent
local PromptType = require(Parent.Parent.PromptType)
local PublishAssetPromptSingleStep = require(Parent.PublishAssetPromptSingleStep)
local PublishAvatarPrompt = require(Parent.PublishAvatarPrompt.PublishAvatarPrompt)
local PublishAvatarAssetPrompt = require(Parent.PublishAvatarAssetPrompt.PublishAvatarAssetPrompt)
local PublishMakeupLookPrompt = require(Parent.PublishMakeupLookPrompt.PublishMakeupLookPrompt)
local ResultModal = require(Parent.ResultModal)
local SelectionCursorProvider = require(CorePackages.Packages.UIBlox).App.SelectionImage.SelectionCursorProvider
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local u94 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local v1 = Roact.PureComponent:extend("PublishAssetPromptApp")
v1.validateProps = t.strictInterface({
    assetType = t.optional(t.enum(Enum.AssetType)),
    assetInstance = t.optional(t.Instance),
    promptType = if not FFlagUseSignalsForPublishAssetPrompt then nil else t.optional(t.string),
    resultModalType = if not FFlagUseSignalsForPublishAssetPrompt then nil else t.optional(t.EnumItem),
})

local function isGamepadInput(a1) -- Line: 53; upvalues: getInputGroup (val), InputType (val)
    return getInputGroup(a1) == InputType.InputTypeConstants.Gamepad
end

function v1.init(a1) -- Line: 58
    a1:setState({screenSize = Vector2.new(0, 0)})

    function a1.absoluteSizeChanged(a1_2) -- Line: 63; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    a1.selectedCoreGuiObject = nil
    a1.selectedGuiObject = nil
end

function v1.render(a1)
    -- Line: 75
    -- upvalues: Roact (val), ResultModal (val), PromptType (val), PublishAssetPromptSingleStep (val)
    -- upvalues: PublishAvatarPrompt (val), PublishAvatarAssetPrompt (val), PublishMakeupLookPrompt (val)
    -- upvalues: ExternalEventConnection (val), UserInputService (val), getInputGroup (val), InputType (val)
    -- upvalues: RoactGamepad (val), SelectionCursorProvider (val), ReactFocusNavigation (val), u94 (val)
    -- upvalues: Provider (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    local v1 = nil

    if a1.props.resultModalType then
        v1 = Roact.createElement(
            ResultModal,
            {screenSize = a1.state.screenSize}
        )
    elseif not a1.props.assetInstance then
        if a1.props.promptType == PromptType.PublishAvatar then
            v1 = Roact.createElement(
                PublishAvatarPrompt,
                {screenSize = a1.state.screenSize}
            )
        elseif a1.props.promptType == PromptType.PublishAvatarAsset then
            v1 = Roact.createElement(
                PublishAvatarAssetPrompt,
                {screenSize = a1.state.screenSize}
            )
        elseif a1.props.promptType == PromptType.PublishMakeupLook then
            v1 = Roact.createElement(
                PublishMakeupLookPrompt,
                {screenSize = a1.state.screenSize}
            )
        end
    elseif a1.props.promptType == PromptType.PublishAssetSingleStep then
        v1 = Roact.createElement(
            PublishAssetPromptSingleStep,
            {screenSize = a1.state.screenSize}
        )
    end

    if v1 == nil then
        return nil
    end

    local createElement_6 = Roact.createElement
    local v2 = {
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        AutoLocalize = false,
        DisplayOrder = -1,
    }
    v2[Roact.Change.AbsoluteSize] = a1.absoluteSizeChanged

    return (createElement_6(
        "ScreenGui",
        v2,
        {
            LastInputTypeConnection = Roact.createElement(
                ExternalEventConnection,
                {
                    event = UserInputService.LastInputTypeChanged,
                    callback = function(a1_2) -- Line: 115; upvalues: a1 (val), getInputGroup (upval), InputType (upval)
                        a1:setState({
                            isGamepad = (getInputGroup(a1_2)) == InputType.InputTypeConstants.Gamepad,
                        })
                    end,
                }
            ),
            PromptFrame = Roact.createElement(
                RoactGamepad.Focusable.Frame,
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    CursorProvider = Roact.createElement(
                        SelectionCursorProvider,
                        {},
                        {
                            FocusNavigationProvider = Roact.createElement(
                                ReactFocusNavigation.FocusNavigationContext.Provider,
                                {value = u94},
                                {
                                    FocusNavigationRegistryProvider = Roact.createElement(
                                        Provider,
                                        nil,
                                        {
                                            FocusNavigationCoreScriptsWrapper = Roact.createElement(
                                                FocusRoot,
                                                {isIsolated = true, isAutoFocusRoot = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.RouterView},
                                                {Prompt = v1}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    ))
end

if FFlagUseSignalsForPublishAssetPrompt then
    return (connectIECPromptWrapper(function(a1, a2) -- Line: 162
        return {
            resultModalType = a1.getResultModalType(a2),
            promptType = a1.getPromptType(a2),
            assetInstance = a1.getAssetInstance(a2),
            assetType = a1.getAssetType(a2),
        }
    end)(v1))
end

return (RoactRodux.connect(function(a1) -- Line: 153
    return {
        resultModalType = a1.promptRequest.resultModalType,
        promptType = a1.promptRequest.promptInfo.promptType,
        assetInstance = a1.promptRequest.promptInfo.assetInstance,
        assetType = a1.promptRequest.promptInfo.assetType,
    }
end)(v1))