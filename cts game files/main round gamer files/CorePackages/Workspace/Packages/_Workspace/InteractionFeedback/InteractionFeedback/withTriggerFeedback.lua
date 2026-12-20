-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.withTriggerFeedback
-- Decompile time: 1.16 ms

local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useTriggerFeedback = require(script.Parent.useTriggerFeedback)

return function(a1) -- Line: 8; upvalues: useTriggerFeedback (val), Cryo (val), React (val)
    return function(a1_2) -- Line: 9; upvalues: useTriggerFeedback (upval), Cryo (upval), React (upval), a1 (val)
        return React.createElement(
            a1,
            (Cryo.Dictionary.join(
                a1_2,
                {triggerFeedback = useTriggerFeedback()}
            ))
        )
    end
end