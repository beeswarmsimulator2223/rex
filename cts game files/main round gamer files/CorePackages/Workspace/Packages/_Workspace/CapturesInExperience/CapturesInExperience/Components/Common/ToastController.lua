-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.ToastController
-- Decompile time: 5.48 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local Toast = Foundation.Toast
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local ToastWithIconAction = require(script.Parent.ToastWithIconAction)
local u23 = {dampingRatio = 1, frequency = 3}
local u27 = UDim.new(0, 296)

return function(a1)
    -- Line: 42
    -- upvalues: React (val), ReactOtter (val), u23 (val), ButtonVariant (val), View (val), ToastWithIconAction (val)
    -- upvalues: u27 (val), Toast (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local useCallback = React.useCallback
    local v1 = {u4, a1.onDismissed}
    local v2 = useCallback(
        function() -- Line: 45; upvalues: u4 (val), a1 (val)
            if not u4 then
                a1.onDismissed()
            end
        end,
        v1
    )
    local v3, u18 = ReactOtter.useAnimatedBinding(-200, v2)
    local v4 = {u18}
    local u24 = React.useCallback(
        function() -- Line: 53; upvalues: u5 (val), u18 (val), ReactOtter (upval), u23 (upval)
            u5(false)
            u18(ReactOtter.spring(-200, u23))
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {a1.show, u18, u24}

    useEffect(
        function() -- Line: 58; upvalues: a1 (val), u5 (val), u18 (val), ReactOtter (upval), u23 (upval), u24 (val)
            if not a1.show then
                u24()
                return
            end

            u5(true)
            u18(ReactOtter.spring(20, u23))
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {a1.show, a1.duration, u24}

    useEffect_2(
        function() -- Line: 67; upvalues: a1 (val), u24 (val)
            if a1.show and 0 < a1.duration then
                local u9 = task.delay(
                    a1.duration,
                    function() -- Line: 69; upvalues: u24 (upval)
                        u24()
                    end
                )
                return function() -- Line: 72; upvalues: u9 (val)
                    task.cancel(u9)
                end
            end

            return nil
        end,
        v5
    )

    local onAction = a1.onAction
    local useMemo = React.useMemo
    local v6 = {a1.actionText, onAction, u24}
    v4 = useMemo(
        function() -- Line: 80; upvalues: a1 (val), onAction (val), u24 (val), ButtonVariant (upval)
            if not a1.actionText then
                return nil
            end

            return {
                {
                    text = a1.actionText,
                    onActivated = function() -- Line: 87; upvalues: onAction (upval), u24 (upval)
                        if onAction then
                            onAction()
                        end

                        u24()
                    end,
                    variant = ButtonVariant.Emphasis,
                },
            }
        end,
        v6
    )
    local iconAction = a1.iconAction
    v6 = v3:map(function(a1) -- Line: 100
        return UDim2.new(0.5, 0, 0, a1)
    end)
    local createElement = React.createElement
    local v7 = {}
    local v8 = if not iconAction or not v4 then
        React.createElement(
            Toast,
            {
                title = a1.title,
                text = a1.text,
                icon = a1.icon,
                actions = v4,
                width = u27,
            }
        )
    else
        React.createElement(
            ToastWithIconAction,
            {
                title = a1.title,
                text = a1.text,
                icon = a1.icon,
                actionText = v4[1].text,
                onAction = v4[1].onActivated,
                iconActionIcon = iconAction.icon,
                onIconAction = function() -- Line: 116; upvalues: iconAction (val), u24 (val)
                    iconAction.onActivated()
                    u24()
                end,
                width = u27,
            }
        )
    v7.Toast = v8

    return createElement(
        View,
        {tag = "size-full-0 auto-y col align-x-center anchor-top-center", Position = v6},
        v7
    )
end