-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.useTriggerFeedback
-- Decompile time: 2.19 ms

local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local triggerFeedback = require(script.Parent.triggerFeedback)
local InteractionFeedbackContext = require(script.Parent.InteractionFeedbackContext)
local RoactUtils = require(Parent.RoactUtils)
local useInputType = RoactUtils.Hooks.useInputType
local useLaserPointerHand = RoactUtils.Hooks.useLaserPointerHand
local React = require(Parent.React)
local isSpatial = (require(Parent.AppCommonLib)).isSpatial

local function useHapticPositionAndRadius()
    -- Line: 15
    -- upvalues: useInputType (val), useLaserPointerHand (val), React (val), isSpatial (val)
    local v1 = useInputType()
    local u3 = useLaserPointerHand()

    return (React.useMemo(
        function() -- Line: 18; upvalues: isSpatial (upval), u3 (val)
            if not isSpatial() then
                return {Vector3.new(0, 0, 0), 100}
            end

            if u3 == "Right" then
                return {Vector3.new(1, 0, 0), 0.1}
            end

            return {Vector3.new(-1, 0, 0), 0.1}
        end,
        {v1, u3}
    ))
end

return function()
    -- Line: 35
    -- upvalues: React (val), InteractionFeedbackContext (val), useHapticPositionAndRadius (val), triggerFeedback (val)
    local u3 = React.useContext(InteractionFeedbackContext)
    local v1 = useHapticPositionAndRadius()
    local u8 = v1[1]
    local u9 = v1[2]

    if not u3 then
        error("useTriggerFeedback must be used within an InteractionFeedbackProvider")
    end

    return (React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 49
            -- upvalues: triggerFeedback (upval), u3 (val), u8 (ref), u9 (ref)
            -- types: a1: string, a3: string?, a4: table?
            return triggerFeedback(a1, a2, u3, u8, u9, a3, a4)
        end,
        {u3, u8, u9}
    ))
end