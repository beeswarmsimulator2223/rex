-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.EnterOutfitNamePrompt
-- Decompile time: 3.64 ms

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
local PromptWithTextField = require(Parent_2.Prompts.PromptWithTextField)
local SignalCreateOutfitPermissionDenied = require(Parent.Thunks.SignalCreateOutfitPermissionDenied)
local PerformCreateOutfit = require(Parent.Thunks.PerformCreateOutfit)
local v1 = Roact.PureComponent:extend("EnterOutfitNamePrompt")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    signalCreateOutfitPermissionDenied = t.callback,
    performCreateOutfit = t.callback,
})

function v1.init(a1) -- Line: 33; upvalues: Roact (val)
    a1:setState({outfitName = "", alertPosition = UDim2.fromScale(0.5, 0.5)})

    a1.textBoxRef = Roact.createRef()

    function a1.confirmCreateOutfit() -- Line: 41; upvalues: a1 (val)
        a1.props.performCreateOutfit(a1.state.outfitName)
    end

    function a1.textUpdated(a1_2) -- Line: 45; upvalues: a1 (val)
        a1:setState({outfitName = a1_2})
    end
end

function v1.render(a1)
    -- Line: 52
    -- upvalues: Roact (val), PromptWithTextField (val), RobloxTranslator (val), ButtonType (val)
    return Roact.createElement(
        PromptWithTextField,
        {
            fieldText = a1.state.outfitName,
            onFieldTextUpdated = a1.textUpdated,
            title = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.EnterOutfitNamePromptTitle"),
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            onActivated = a1.props.signalCreateOutfitPermissionDenied,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.EnterOutfitNamePromptNo"),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDisabled = a1.state.outfitName == "",
                            onActivated = a1.confirmCreateOutfit,
                            text = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.EnterOutfitNamePromptYes"),
                        },
                    },
                },
            },
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 82
        return {screenSize = a1.screenSize}
    end,
    function(a1) -- Line: 88; upvalues: SignalCreateOutfitPermissionDenied (val), PerformCreateOutfit (val)
        return {
            signalCreateOutfitPermissionDenied = function() -- Line: 90; upvalues: a1 (val), SignalCreateOutfitPermissionDenied (upval)
                return a1(SignalCreateOutfitPermissionDenied)
            end,
            performCreateOutfit = function(a1_2) -- Line: 94; upvalues: a1 (val), PerformCreateOutfit (upval)
                return a1(PerformCreateOutfit(a1_2))
            end,
        }
    end
)(v1)