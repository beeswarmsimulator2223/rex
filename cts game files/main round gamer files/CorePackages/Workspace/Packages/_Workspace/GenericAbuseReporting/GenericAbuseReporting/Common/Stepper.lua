-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.Stepper
-- Decompile time: 9.18 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant

local function validateSteps(a1) -- Line: 58; types: a1: table
    if a1 and type(a1) == "table" then
        local stepId

        for k, v in pairs(a1) do
            if k ~= v.stepId then
                stepId = v.stepId
                return (("Step id mismatch: key %* does not match step.stepId %*"):format(k, stepId)), false
            end
        end

        return "", true
    end

    return "Steps must not be nil and be a table", false
end

return React.memo(function(a1)
    -- Line: 70
    -- upvalues: React (val), validateSteps (val), Cryo (val), View (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local v1, v2
    local u4, u5 = React.useState(a1.currentStep)
    local u10, u11 = React.useState({a1.currentStep})
    local useCallback = React.useCallback
    local v3 = {a1.onErrorCallback}
    local u17 = useCallback(
        function(a1_2) -- Line: 74; upvalues: a1 (val)
            if a1.onErrorCallback then
                a1.onErrorCallback(a1_2)
                return
            end

            warn(a1_2)
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {a1.steps, a1.onErrorCallback, u17}

    useEffect(
        function() -- Line: 82; upvalues: validateSteps (upval), a1 (val), u17 (val)
            local v1, v2 = validateSteps(a1.steps)

            if not v2 then
                u17(v1)
            end
        end,
        v4
    )

    local useMemo = React.useMemo
    v4 = {u4, a1.steps}
    local u32 = useMemo(
        function() -- Line: 89; upvalues: a1 (val), u4 (val)
            return a1.steps and a1.steps[u4]
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.steps, u10}
    local u39 = useCallback_2(
        function(a1_2) -- Line: 95; upvalues: a1 (val), u5 (val), u10 (val), u11 (val), Cryo (upval)
            if not a1.steps[a1_2] then
                return false
            end

            u5(a1_2)

            local u11_2 = table.find(u10, a1_2)

            if not u11_2 then
                u11(function(a1) -- Line: 112; upvalues: a1_2 (val)
                    local v1 = table.clone(a1)
                    table.insert(v1, a1_2)

                    return v1
                end)
            else
                u11(function(a1) -- Line: 105; upvalues: Cryo (upval), u11_2 (val)
                    if #a1 == 0 then
                        return a1
                    end

                    return Cryo.List.removeRange(a1, u11_2 + 1, #a1)
                end)
            end

            return true
        end,
        v5
    )
    local v6 = {u32, u39}
    v4 = React.useCallback(
        function() -- Line: 122; upvalues: u32 (val), u39 (val)
            if not u32 then
                return
            end

            if u32.validateState and not u32.validateState() then
                return
            end

            if u39(u32.predefinedNextStepId) and u32.onStepContinue then
                u32.onStepContinue()
            end
        end,
        v6
    )
    local v7 = {u10, u32, u39}
    v5 = React.useCallback(
        function() -- Line: 136; upvalues: u10 (val), u39 (val), u32 (val)
            local v1 = u10[#u10 - 1]

            if v1 and u39(v1) and u32 and u32.onStepCancel then
                u32.onStepCancel()
            end
        end,
        v7
    )

    if u32 == nil then
        return nil
    end

    local createElement = React.createElement
    local v8 = {
        ContentContainer = React.createElement(
            View,
            {tag = "size-full-0 auto-y", LayoutOrder = 0},
            u32.content
        ),
    }
    local createElement_2 = React.createElement
    local v9 = {
        LayoutOrder = 1,
        tag = ("size-full-0 auto-y padding-y-small gap-small row %*"):format(u32.stepStyle and u32.stepStyle.buttonXAlignment),
    }
    local v10 = {}

    if not u32.labels or not u32.labels.backButton then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v2 = {LayoutOrder = 0, onActivated = v5, text = u32.labels.backButton}
        local variant = u32.stepStyle
            and u32.stepStyle.backButton and u32.stepStyle.backButton.variant
            or ButtonVariant.Text
        v2.variant = variant
        v2.fillBehavior = u32.stepStyle
            and u32.stepStyle.backButton and u32.stepStyle.backButton.fillBehavior
            or nil
        v1 = createElement_3(Button, v2)
    end

    v10.BackButton = v1

    if not u32.labels or not u32.labels.continueButton then
        v1 = nil
    else
        local createElement_4 = React.createElement
        v2 = {LayoutOrder = 1, onActivated = v4, text = u32.labels.continueButton}
        local variant_2 = u32.stepStyle
            and u32.stepStyle.continueButton and u32.stepStyle.continueButton.variant
            or ButtonVariant.Standard
        v2.variant = variant_2
        v2.fillBehavior = u32.stepStyle
            and u32.stepStyle.continueButton
                and u32.stepStyle.continueButton.fillBehavior
            or nil
        v1 = createElement_4(Button, v2)
    end

    v10.ContinueButton = v1
    v8.ButtonRow = createElement_2(View, v9, v10)
    v8.FooterContainer = if not u32.footer then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y col", LayoutOrder = 2},
            {
                Divider = React.createElement(
                    View,
                    {tag = "size-full-50 bg-shift-100 padding-bottom-medium", LayoutOrder = 0}
                ),
                Footer = React.createElement(
                    View,
                    {tag = "auto-xy padding-top-medium"},
                    u32.footer
                ),
            }
        )

    return (createElement(
        View,
        {tag = "auto-xy col flex-between"},
        v8
    ))
end)