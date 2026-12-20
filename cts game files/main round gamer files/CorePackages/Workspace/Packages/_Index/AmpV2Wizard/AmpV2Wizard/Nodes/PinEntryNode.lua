-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.PinEntryNode
-- Decompile time: 9.08 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

require(AmpV2Wizard.Types)

local FullPageChrome = require(AmpV2Wizard.FullPageChrome)
local CodeInput = require(AmpV2Wizard.CodeInput)
local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)

return function(a1)
    -- Line: 47
    -- upvalues: OdpAnalytics (val), React (val), View (val), Text (val), CodeInput (val), FullPageChrome (val)
    local props = a1.props
    local report = a1.report
    local transitions = a1.transitions
    local u7 = OdpAnalytics.useOdpAnalytics(a1.ctx)
    local v1, u12 = React.useState("")
    local v2, u17 = React.useState(false)
    local u21 = React.useRef(false)
    local u25 = React.useRef(nil)
    local u29 = React.useRef(false)
    local v3 = {u7}

    React.useEffect(
        function() -- Line: 60; upvalues: u29 (val), u7 (val)
            if not u29.current then
                u29.current = true
                u7.pinEntryShown()
            end
        end,
        v3
    )

    local u39 = React.useRef(0)
    local v4 = {props}

    React.useEffect(
        function() -- Line: 72; upvalues: u12 (val), u17 (val), u21 (val), u39 (val)
            u12("")
            u17(false)

            u21.current = false
            u39.current = 0
        end,
        v4
    )

    local u49 = React.useRef(nil)
    local v5 = {props, u7}

    React.useEffect(
        function() -- Line: 81; upvalues: u49 (val), props (val), u7 (val)
            if u49.current == props then
                return
            end

            u49.current = props

            if props.error ~= nil and props.error ~= "" then
                u7.pinEntryIncorrect()
            end
        end,
        v5
    )

    v5 = {u7}
    v3 = React.useCallback(
        function(a1) -- Line: 91; upvalues: u39 (val), u7 (val), u12 (val); types: a1: string
            if #a1 ~= u39.current then
                u39.current = #a1
                u7.pinEntryDigitsChanged(#a1)
            end

            u12(a1)
        end,
        v5
    )
    local v6 = {report}
    v4 = React.useCallback(
        function(a1) -- Line: 99; upvalues: report (val); types: a1: string
            report(
                "Success",
                {pin = a1}
            )
        end,
        v6
    )
    local v7 = {report, u7}
    v5 = React.useCallback(
        function() -- Line: 103; upvalues: u25 (val), u7 (val), report (val)
            local current = u25.current

            if current ~= nil then
                current.releaseFocus()
            end

            u7.pinEntryForgotPin()
            report("ForgotPin")
        end,
        v7
    )
    local v8 = {report}
    v6 = React.useCallback(
        function() -- Line: 114; upvalues: u25 (val), report (val)
            local current = u25.current

            if current ~= nil then
                current.releaseFocus()
            end

            report("Back")
        end,
        v8
    )
    local v9 = {report}
    v7 = React.useCallback(
        function() -- Line: 122; upvalues: u25 (val), report (val)
            local current = u25.current

            if current ~= nil then
                current.releaseFocus()
            end

            report("Cancel")
        end,
        v9
    )
    local v10 = {u7}
    v8 = React.useCallback(
        function() -- Line: 130; upvalues: u21 (val), u7 (val), u17 (val)
            local v1 = not u21.current
            u21.current = v1

            u7.pinEntryRevealToggled(v1)
            u17(v1)
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {
        Copy = React.createElement(
            View,
            {tag = "col gap-none size-full-0 auto-y padding-x-xlarge", LayoutOrder = 1},
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-left content-emphasis",
                        LayoutOrder = 1,
                        Text = props.title,
                    }
                ),
                Description = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
                        LayoutOrder = 2,
                        Text = props.description,
                    }
                ),
                ForgotPin = React.createElement(
                    Text,
                    {
                        RichText = true,
                        tag = "auto-xy text-body-large text-align-x-left content-default",
                        LayoutOrder = 3,
                        Text = ("<u>%*</u>"):format(props.forgotPinLabel),
                        onActivated = v5,
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v12 = {}
    local createElement_7 = React.createElement
    local v13 = {
        InputLabel = React.createElement(
            Text,
            {
                tag = "auto-xy text-title-medium text-align-x-left content-emphasis",
                LayoutOrder = 1,
                Text = props.inputLabel,
            }
        ),
    }
    local createElement_9 = React.createElement
    local v14 = {tag = "auto-xy text-title-medium content-default", LayoutOrder = 2}
    local hidePinLabel = if not v2 then props.showPinLabel else props.hidePinLabel
    v14.Text = hidePinLabel
    v14.onActivated = v8
    v13.RevealToggle = createElement_9(Text, v14)
    v12.Label = createElement_7(
        View,
        {
            tag = "row flex-between align-y-center gap-xsmall size-full-0 auto-y padding-bottom-small",
            LayoutOrder = 1,
        },
        v13
    )
    v12.Input = React.createElement(
        CodeInput,
        {
            length = 6,
            LayoutOrder = 2,
            value = v1,
            onChanged = v3,
            onComplete = v4,
            isMasked = not v2,
            controlRef = u25,
        }
    )
    v12.Error = if props.error == nil or props.error == "" then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y padding-top-small text-body-small text-wrap text-align-x-left content-system-alert",
                LayoutOrder = 3,
                Text = props.error,
            }
        )
    v11.Field = createElement_6(
        View,
        {tag = "col gap-none size-full-0 auto-y padding-x-xlarge", LayoutOrder = 2},
        v12
    )
    v9 = createElement(
        View,
        {tag = "col gap-xlarge size-full-0 auto-y padding-y-xlarge"},
        v11
    )
    local createElement_12 = React.createElement
    v11 = {title = props.headerTitle}
    v11.onBack = if transitions == nil then nil else if transitions.Back == nil then nil else v6
    v11.onClose = if transitions == nil then
        nil
    else
        if transitions.Back ~= nil then nil else if transitions.Cancel == nil then nil else v7

    return createElement_12(
        FullPageChrome,
        v11,
        {Content = v9}
    )
end