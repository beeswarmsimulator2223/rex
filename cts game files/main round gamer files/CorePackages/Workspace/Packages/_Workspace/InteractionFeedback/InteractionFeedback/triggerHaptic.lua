-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.triggerHaptic
-- Decompile time: 1.32 ms

local Parent = (script:FindFirstAncestor("InteractionFeedback")).Parent
local Cryo = require(Parent.Cryo)

require(script.Parent.InteractionFeedbackContext)

local sendHapticAnalytics = require(script.Parent.sendHapticAnalytics)
local u19 = {}

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 12
    -- upvalues: u19 (val), Cryo (val), sendHapticAnalytics (val)
    -- types: a2: vector, a3: number, a4: string?, a6: string?, a7: table?
    if not u19[a1] then
        u19[a1] = (Instance.new("HapticEffect"))
        local v1 = u19[a1]
        v1.Parent = workspace
        u19[a1].Type = a1
    end

    u19[a1].Position = a2
    u19[a1].Radius = a3

    u19[a1]:Play()

    if a6 then
        sendHapticAnalytics(
            Cryo.Dictionary.join(
                {hapticType = a1.Name, contextKey = a4, interactionType = a5},
                a7 or {}
            ),
            a6
        )
    end
end