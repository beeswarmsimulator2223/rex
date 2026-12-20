-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.RenameOutfitPrompt
-- Decompile time: 3.37 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local PromptWithTextField = require(Parent_2.Prompts.PromptWithTextField)
local SignalRenameOutfitPermissionDenied = require(Parent.Thunks.SignalRenameOutfitPermissionDenied)
local PerformRenameOutfit = require(Parent.Thunks.PerformRenameOutfit)
local AvatarEditorPromptsPolicy = require(Parent.AvatarEditorPromptsPolicy)
local v1 = Roact.PureComponent:extend("RenameOutfitNamePrompt")
v1.validateProps = t.strictInterface({
    outfitId = t.integer,
    outfitName = t.string,
    screenSize = t.Vector2,
    signalRenameOutfitPermissionDenied = t.callback,
    performRenameOutfit = t.callback,
    showCustomOutfitNames = t.boolean,
})

function v1.init(a1) -- Line: 43
    a1:setState({outfitName = "", alertPosition = UDim2.fromScale(0.5, 0.5)})

    function a1.textUpdated(a1_2) -- Line: 49; upvalues: a1 (val)
        a1:setState({outfitName = a1_2})
    end

    function a1.confirmRenameOutfit() -- Line: 55; upvalues: a1 (val)
        a1.props.performRenameOutfit(a1.state.outfitName)
    end
end

function v1.render(a1)
    -- Line: 60
    -- upvalues: Roact (val), InteractiveAlert (val), RobloxTranslator (val), ButtonType (val)
    -- upvalues: PromptWithTextField (val)
    if not a1.props.showCustomOutfitNames then
        return Roact.createElement(
            InteractiveAlert,
            {
                isMiddleContentFocusable = false,
                title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DisabledRenameOutfitPromptTitle"),
                bodyText = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DisabledRenameOutfitPromptText"),
                buttonStackInfo = {
                    buttons = {
                        {
                            isDefaultChild = true,
                            buttonType = ButtonType.PrimarySystem,
                            props = {
                                onActivated = a1.props.signalRenameOutfitPermissionDenied,
                                text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DisabledRenameOutfitPromptOkay"),
                            },
                        },
                    },
                },
                position = UDim2.fromScale(0.5, 0.5),
                screenSize = a1.props.screenSize,
            }
        )
    end

    return Roact.createElement(
        PromptWithTextField,
        {
            fieldText = a1.state.outfitName,
            onFieldTextUpdated = a1.textUpdated,
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.RenameOutfitNamePromptTitle"),
            bodyText = RobloxTranslator:FormatByKey(
                "CoreScripts.AvatarEditorPrompts.RenameOutfitPromptText",
                {RBX_NAME = a1.props.outfitName}
            ),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalRenameOutfitPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.EnterOutfitNamePromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDisabled = a1.state.outfitName == "",
                            onActivated = a1.confirmRenameOutfit,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.EnterOutfitNamePromptYes"),
                        },
                    },
                },
            },
        }
    )
end

v1 = RoactRodux.connect(
    function(a1) -- Line: 119
        return {
            outfitId = a1.promptInfo.outfitId,
            outfitName = a1.promptInfo.outfitName,
            screenSize = a1.screenSize,
        }
    end,
    function(a1) -- Line: 127; upvalues: SignalRenameOutfitPermissionDenied (val), PerformRenameOutfit (val)
        return {
            signalRenameOutfitPermissionDenied = function() -- Line: 129; upvalues: a1 (val), SignalRenameOutfitPermissionDenied (upval)
                return a1(SignalRenameOutfitPermissionDenied)
            end,
            performRenameOutfit = function(a1_2) -- Line: 133; upvalues: a1 (val), PerformRenameOutfit (upval)
                return a1(PerformRenameOutfit(a1_2))
            end,
        }
    end
)(v1)

return (AvatarEditorPromptsPolicy.connect(function(a1, a2) -- Line: 141
    return {showCustomOutfitNames = a1.getCustomOutfitNames()}
end)(v1))