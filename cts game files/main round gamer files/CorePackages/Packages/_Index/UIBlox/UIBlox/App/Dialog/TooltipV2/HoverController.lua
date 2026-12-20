-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.TooltipV2.HoverController
-- Decompile time: 2.34 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local LuauPolyfill = require(Parent_2.LuauPolyfill)

require(Parent_3.Types)

local Constants = require(Parent_3.Constants)
local TooltipController = require(Parent_3.TooltipController)
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local UIBloxConfig = require(Parent.UIBloxConfig)

return function(a1)
    -- Line: 17
    -- upvalues: React (val), UIBloxConfig (val), Constants (val), ControlState (val), LuauPolyfill (val)
    -- upvalues: TooltipController (val)
    local v1, u5 = React.useState(false)
    local u10 = React.useRef(tick())
    local useEffect = React.useEffect
    local v2 = if not UIBloxConfig.enableTooltipV2HoverControllerReRenderFix then nil else {}

    useEffect(
        function() -- Line: 21; upvalues: u10 (val)
            return function() -- Line: 22; upvalues: u10 (upval)
                u10.current = tick()
            end
        end,
        v2
    )

    local delayTime = a1.delayTime

    if not delayTime then
        delayTime = Constants.DEFAULT_DELAY_TIME
    end

    local v3 = {delayTime}
    local u37 = React.useCallback(
        function(a1_2, a2) -- Line: 30; upvalues: a1 (val), u5 (val), ControlState (upval), u10 (val), delayTime (val)
            if a1.disabled then
                u5(false)
                return
            end

            if a2 ~= ControlState.Hover and a2 ~= ControlState.Selected then
                if a1_2 == ControlState.Hover or a1_2 == ControlState.Selected then
                    u10.current = tick()
                    u5(false)
                end

                return
            end

            local current = u10.current
            delay(
                delayTime,
                function() -- Line: 37; upvalues: u10 (upval), current (val), u5 (upval)
                    if u10.current == current then
                        u5(true)
                    end
                end
            )
        end,
        v3
    )

    return React.createElement(
        TooltipController,
        (LuauPolyfill.Object.assign(
            {},
            a1,
            {
                delayTime = LuauPolyfill.Object.None,
                active = v1,
                renderTriggerPoint = function(a1_2) -- Line: 52; upvalues: a1 (val), u37 (val)
                    return a1.renderTriggerPoint(a1_2, u37)
                end,
            }
        ))
    )
end