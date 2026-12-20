-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdsEudsa.AdsEudsa.AdsEuDsaPromptUI
-- Decompile time: 4.64 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local RobloxTranslator = require(Parent.RobloxTranslator)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local useStyle = UIBlox.Core.Style.useStyle
local u38 = RobloxTranslator:FormatByKey("CoreScripts.Ads.Label.WhyThisAd")
local u42 = RobloxTranslator:FormatByKey("CoreScripts.Ads.Action.Close")
local v1 = Roact.Component:extend("InteractiveAlert")

function v1.init(a1) -- Line: 28
    a1.state = {animating = false, screenSize = Vector2.new(0, 0)}
end

function v1:renderWithStyle(a2)
    -- Line: 35
    -- upvalues: ButtonType (val), u42 (val), Roact (val), InteractiveAlert (val), u38 (val)
    local v1 = {
        isDefaultChild = true,
        buttonType = ButtonType.PrimarySystem,
        props = {
            onActivated = function() -- Line: 39; upvalues: self (val)
                self.props.handler:hidePrompt()
            end,
            text = u42,
        },
    }
    local createFragment = Roact.createFragment
    local v2 = {}
    local createElement = Roact.createElement
    local v3 = {
        Selectable = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }

    v3[Roact.Change.AbsoluteSize] = function(a1) -- Line: 55; upvalues: self (val)
        self:setState({screenSize = a1.AbsoluteSize})
    end

    v2.Frame = createElement(
        "Frame",
        v3,
        {
            InteractiveAlert = Roact.createElement(
                InteractiveAlert,
                {
                    screenSize = self.state.screenSize,
                    title = u38,
                    bodyText = self.props.bodyText,
                    buttonStackInfo = {buttons = {v1}},
                }
            ),
        }
    )

    return createFragment(v2)
end

function v1.render(a1) -- Line: 76
    return a1:renderWithStyle(a1.props.style)
end

local u51 = v1

return function(a1)
    -- Line: 81
    -- upvalues: useStyle (val), Cryo (val), Roact (val), CoreScriptsRootProvider (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u51 (val)
    return Roact.createElement(
        CoreScriptsRootProvider,
        {},
        {
            FocusNavigationCoreScriptsWrapper = Roact.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {
                    WrappedEuDsaPrompt = Roact.createElement(
                        u51,
                        (Cryo.Dictionary.join(
                            a1,
                            {style = useStyle()}
                        ))
                    ),
                }
            ),
        }
    )
end