-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.DeleteOutfitPrompt
-- Decompile time: 5.28 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local LoadableImage = UIBlox.App.Loading.LoadableImage

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent = script.Parent.Parent.Parent
local SignalDeleteOutfitPermissionDenied = require(Parent.Thunks.SignalDeleteOutfitPermissionDenied)
local PerformDeleteOutfit = require(Parent.Thunks.PerformDeleteOutfit)
local AvatarEditorPromptsPolicy = require(Parent.AvatarEditorPromptsPolicy)
local v1 = Roact.PureComponent:extend("DeleteOutfitPrompt")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    outfitId = t.integer,
    outfitName = t.string,
    performDeleteOutfit = t.callback,
    signalDeleteOutfitPermissionDenied = t.callback,
    showCustomOutfitNames = t.boolean,
})

function v1.init(a1) -- Line: 43; upvalues: Roact (val), LoadableImage (val)
    function a1.renderAlertMiddleContent() -- Line: 44; upvalues: a1 (val), Roact (upval), LoadableImage (upval)
        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 150)},
            {
                Thumnail = Roact.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        useShimmerAnimationWhileLoading = true,
                        showFailedStateWhenLoadingFailed = true,
                        Position = UDim2.fromScale(0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Size = UDim2.fromOffset(150, 150),
                        Image = "rbxthumb://type=Outfit&id=" .. a1.props.outfitId .. "&w=150&h=150",
                    }
                ),
            }
        )
    end
end

function v1.render(a1)
    -- Line: 64
    -- upvalues: RobloxTranslator (val), Roact (val), InteractiveAlert (val), ButtonType (val)
    return Roact.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DeleteOutfitPromptTitle"),
            bodyText = if not a1.props.showCustomOutfitNames then
                RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DeleteOutfitPromptTextNoName")
            else
                RobloxTranslator:FormatByKey(
                    "CoreScripts.AvatarEditorPrompts.DeleteOutfitPromptText",
                    {RBX_NAME = a1.props.outfitName}
                ),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalDeleteOutfitPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DeleteOutfitPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.props.performDeleteOutfit,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.DeleteOutfitPromptYes"),
                        },
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = a1.props.screenSize,
            middleContent = a1.renderAlertMiddleContent,
        }
    )
end

v1 = RoactRodux.connect(
    function(a1) -- Line: 103
        return {
            screenSize = a1.screenSize,
            outfitId = a1.promptInfo.outfitId,
            outfitName = a1.promptInfo.outfitName,
        }
    end,
    function(a1) -- Line: 111; upvalues: SignalDeleteOutfitPermissionDenied (val), PerformDeleteOutfit (val)
        return {
            signalDeleteOutfitPermissionDenied = function() -- Line: 113; upvalues: a1 (val), SignalDeleteOutfitPermissionDenied (upval)
                return a1(SignalDeleteOutfitPermissionDenied)
            end,
            performDeleteOutfit = function() -- Line: 117; upvalues: a1 (val), PerformDeleteOutfit (upval)
                return a1(PerformDeleteOutfit)
            end,
        }
    end
)(v1)

return (AvatarEditorPromptsPolicy.connect(function(a1, a2) -- Line: 125
    return {showCustomOutfitNames = a1.getCustomOutfitNames()}
end)(v1))