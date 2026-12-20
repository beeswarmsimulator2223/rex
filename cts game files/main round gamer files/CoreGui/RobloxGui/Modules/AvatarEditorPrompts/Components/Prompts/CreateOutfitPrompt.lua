-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.CreateOutfitPrompt
-- Decompile time: 3.28 ms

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
local PromptWithAvatarViewport = require(Parent_2.Prompts.PromptWithAvatarViewport)
local SignalCreateOutfitPermissionDenied = require(Parent.Thunks.SignalCreateOutfitPermissionDenied)
local CreateOutfitConfirmed = require(Parent.Actions.CreateOutfitConfirmed)
local PerformCreateOutfit = require(Parent.Thunks.PerformCreateOutfit)
local AvatarEditorPromptsPolicy = require(Parent.AvatarEditorPromptsPolicy)
local v1 = Roact.PureComponent:extend("CreateOutfitPrompt")
v1.validateProps = t.strictInterface({
    humanoidDescription = t.instanceOf("HumanoidDescription"),
    rigType = t.enum(Enum.HumanoidRigType),
    createOutfitConfirmed = t.callback,
    signalCreateOutfitPermissionDenied = t.callback,
    performCreateOutfit = t.callback,
    showCustomOutfitNames = t.boolean,
})

function v1.render(a1)
    -- Line: 41
    -- upvalues: Roact (val), PromptWithAvatarViewport (val), RobloxTranslator (val), ButtonType (val)
    return Roact.createElement(
        PromptWithAvatarViewport,
        {
            humanoidDescription = a1.props.humanoidDescription,
            rigType = a1.props.rigType,
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.CreateOutfitPromptTitle"),
            bodyText = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.CreateOutfitPromptText"),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalCreateOutfitPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.CreateOutfitPromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = if not a1.props.showCustomOutfitNames then
                                a1.props.performCreateOutfit
                            else
                                a1.props.createOutfitConfirmed,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.CreateOutfitPromptYes"),
                        },
                    },
                },
            },
        }
    )
end

v1 = RoactRodux.connect(
    function(a1) -- Line: 77
        return {
            humanoidDescription = a1.promptInfo.humanoidDescription,
            rigType = a1.promptInfo.rigType,
        }
    end,
    function(a1)
        -- Line: 84
        -- upvalues: SignalCreateOutfitPermissionDenied (val), CreateOutfitConfirmed (val), PerformCreateOutfit (val)
        return {
            signalCreateOutfitPermissionDenied = function() -- Line: 86; upvalues: a1 (val), SignalCreateOutfitPermissionDenied (upval)
                return a1(SignalCreateOutfitPermissionDenied)
            end,
            createOutfitConfirmed = function() -- Line: 90; upvalues: a1 (val), CreateOutfitConfirmed (upval)
                return a1(CreateOutfitConfirmed())
            end,
            performCreateOutfit = function() -- Line: 94; upvalues: a1 (val), PerformCreateOutfit (upval)
                return a1(PerformCreateOutfit(""))
            end,
        }
    end
)(v1)

return (AvatarEditorPromptsPolicy.connect(function(a1, a2) -- Line: 102
    return {showCustomOutfitNames = a1.getCustomOutfitNames()}
end)(v1))