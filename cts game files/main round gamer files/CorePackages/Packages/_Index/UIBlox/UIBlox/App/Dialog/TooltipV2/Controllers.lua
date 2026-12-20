-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.TooltipV2.Controllers
-- Decompile time: 1.37 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local LuauPolyfill = require(Parent.LuauPolyfill)

require(Parent_2.Types)

local TooltipController = require(Parent_2.TooltipController)
local HoverController = require(Parent_2.HoverController)

local function createControllerFunction(a1) -- Line: 14; upvalues: LuauPolyfill (val), React (val)
    return function(a1_2, a2, a3) -- Line: 15; upvalues: LuauPolyfill (upval), React (upval), a1 (val)
        return React.createElement(
            a1,
            (LuauPolyfill.Object.assign(
                {},
                a2,
                {tooltipProps = a1_2, renderTriggerPoint = a3}
            ))
        )
    end
end

return {
    withTooltip = function(a1, a2, a3) -- Line: 15; upvalues: LuauPolyfill (val), React (val), TooltipController (val)
        return React.createElement(
            TooltipController,
            (LuauPolyfill.Object.assign(
                {},
                a2,
                {tooltipProps = a1, renderTriggerPoint = a3}
            ))
        )
    end,
    withHoverTooltip = function(a1, a2, a3) -- Line: 15; upvalues: LuauPolyfill (val), React (val), HoverController (val)
        return React.createElement(
            HoverController,
            (LuauPolyfill.Object.assign(
                {},
                a2,
                {tooltipProps = a1, renderTriggerPoint = a3}
            ))
        )
    end,
}