-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.createUpsellNode
-- Decompile time: 2.36 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Foundation = require(Parent.Foundation)
local Loading = Foundation.Loading
local IconSize = Foundation.Enums.IconSize

require(AmpV2Wizard.Types)

local FFlagAmpV2WizardRetryAmp = require(AmpV2Wizard.Flags.FFlagAmpV2WizardRetryAmp)

return function(a1)
    -- Line: 35
    -- upvalues: useNavigation (val), useDispatch (val), React (val), FFlagAmpV2WizardRetryAmp (val), Loading (val)
    -- upvalues: IconSize (val)
    -- types: a1: function
    return function(a1_2)
        -- Line: 36
        -- upvalues: useNavigation (upval), useDispatch (upval), React (upval), a1 (val)
        -- upvalues: FFlagAmpV2WizardRetryAmp (upval), Loading (upval), IconSize (upval)
        local props = a1_2.props
        local ctx = a1_2.ctx
        local report = a1_2.report
        local u5 = useNavigation()
        local u7 = useDispatch()
        local v1 = if not FFlagAmpV2WizardRetryAmp then {} else {props}

        React.useEffect(
            function() -- Line: 46; upvalues: a1 (upval), u5 (val), u7 (val), props (val), ctx (val), report (val)
                a1(
                    {navigation = u5, dispatch = u7},
                    props,
                    ctx,
                    report
                )
            end,
            v1
        )

        return React.createElement(
            Loading,
            {
                size = IconSize.Medium,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }
        )
    end
end