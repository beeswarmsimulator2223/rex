-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.triggerFeedback
-- Decompile time: 1.79 ms

local Parent = (script:FindFirstAncestor("InteractionFeedback")).Parent
local SoundManager_2 = require(Parent.SoundManager)
local SoundManager = SoundManager_2.SoundManager
local Sounds = SoundManager_2.Sounds
local SoundGroups = SoundManager_2.SoundGroups

require(script.Parent.InteractionFeedbackContext)

local triggerHaptic = require(script.Parent.triggerHaptic)
SoundManager.init()

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 16
    -- upvalues: Sounds (val), SoundManager (val), SoundGroups (val), triggerHaptic (val)
    -- types: a1: string, a4: vector, a5: number, a6: string?, a7: table?
    if not a3 then
        error("No config table was provided to InteractionFeedbackManager. Something is wrong.")
    end

    local v1 = a3[a1]

    if not v1 then
        return
    end

    local v2 = v1[a2]

    if not v2 then
        return
    end

    local Sound = v2.Sound

    if Sound then
        local v3 = Sounds[Sound]

        if not v3 then
            error("Sound " .. Sound .. " not found in SoundManager given contextKey: " .. a1 .. " and interactionType: " .. (tostring(a2)) .. ". Please check the Sounds.lua file.")
        end

        SoundManager:PlaySound(
            v3.Name,
            {},
            SoundGroups.AppBackground
        )
    end

    local Haptic = v2.Haptic

    if Haptic then
        triggerHaptic(Haptic, a4, a5, a1, a2, a6, a7)
    end
end