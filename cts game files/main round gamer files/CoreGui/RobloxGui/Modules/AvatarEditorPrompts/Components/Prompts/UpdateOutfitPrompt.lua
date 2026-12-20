-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.UpdateOutfitPrompt
-- Decompile time: 2.59 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local ButtonType = require(CorePackages.Packages.UIBlox).App.Button.Enum.ButtonType

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local SignalUpdateOutfitPermissionDenied = require(Parent.Thunks.SignalUpdateOutfitPermissionDenied)
local PerformUpdateOutfit = require(Parent.Thunks.PerformUpdateOutfit)
local PromptWithAvatarViewport = require(Parent_2.Prompts.PromptWithAvatarViewport)
local AvatarEditorPromptsPolicy = require(Parent.AvatarEditorPromptsPolicy)
local v1 = Roact.PureComponent:extend("UpdateOutfitPrompt")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    humanoidDescription = t.instanceOf("HumanoidDescription"),
    rigType = t.enum(Enum.HumanoidRigType),
    outfitName = t.string,
    signalUpdateOutfitPermissionDenied = t.callback,
    performUpdateOutfit = t.callback,
    showCustomOutfitNames = t.boolean,
})

function v1.render(a1)
    -- Line: 45
    -- upvalues: RobloxTranslator (val), Roact (val), PromptWithAvatarViewport (val), ButtonType (val)
    return Roact.createElement(
        PromptWithAvatarViewport,
        {
            humanoidDescription = a1.props.humanoidDescription,
            rigType = a1.props.rigType,
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.UpdateOutfitPromptTitle"),
            bodyText = if not a1.props.showCustomOutfitNames then
                RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.UpdateOutfitPromptTextNoOutfitName")
            else
                RobloxTranslator:FormatByKey(
                    "CoreScripts.AvatarEditorPrompts.UpdateOutfitPromptText",
                    {RBX_NAME = a1.props.outfitName}
                ),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalUpdateOutfitPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.UpdateOutfitPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.props.performUpdateOutfit,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.UpdateOutfitPromptYes"),
                        },
                    },
                },
            },
        }
    )
end

v1 = RoactRodux.connect(
    function(a1) -- Line: 83
        return {
            screenSize = a1.screenSize,
            humanoidDescription = a1.promptInfo.humanoidDescription,
            rigType = a1.promptInfo.rigType,
            outfitName = a1.promptInfo.outfitName,
        }
    end,
    function(a1) -- Line: 92; upvalues: SignalUpdateOutfitPermissionDenied (val), PerformUpdateOutfit (val)
        return {
            signalUpdateOutfitPermissionDenied = function() -- Line: 94; upvalues: a1 (val), SignalUpdateOutfitPermissionDenied (upval)
                return a1(SignalUpdateOutfitPermissionDenied)
            end,
            performUpdateOutfit = function() -- Line: 98; upvalues: a1 (val), PerformUpdateOutfit (upval)
                return a1(PerformUpdateOutfit)
            end
                or nil,
        }
    end
)(v1)

return (AvatarEditorPromptsPolicy.connect(function(a1, a2) -- Line: 106
    return {showCustomOutfitNames = a1.getCustomOutfitNames()}
end)(v1))