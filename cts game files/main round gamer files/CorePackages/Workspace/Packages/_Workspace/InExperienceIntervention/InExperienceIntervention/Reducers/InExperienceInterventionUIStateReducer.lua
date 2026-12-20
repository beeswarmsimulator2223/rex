-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceIntervention.InExperienceIntervention.Reducers.InExperienceInterventionUIStateReducer
-- Decompile time: 4.74 ms

local InExperienceIntervention = script:FindFirstAncestor("InExperienceIntervention")
local Parent = InExperienceIntervention.Parent

require(InExperienceIntervention.Utils.Types)

local Constants = require(Parent.InterventionShared).Utils.Constants
local UIStateActions = Constants.UIStateActions
local u21 = game:DefineFastInt("ChatInterventionUIRateLimitWindowSec", 5)
local u27 = game:DefineFastFlag("RateLimitNudgeToast", false)
local u33 = game:DefineFastFlag("RateLimitTimeoutToast", false)
local u39 = game:DefineFastFlag("RateLimitNudgeDialog", false)
local u45 = game:DefineFastFlag("RateLimitTimeoutDialog", false)

return function(a1, a2)
    -- Line: 13
    -- upvalues: u21 (val), u33 (val), Constants (val), u27 (val), u39 (val), u45 (val), UIStateActions (val)
    local v1, v2
    local v3 = table.clone(a1)
    local type = a2.type
    local v4 = DateTime.now().UnixTimestamp - a1.dispatchTimestamp < u21
    local v5 = a2.treatmentType == a1.treatmentType
    local v6 = false

    if u33 then
        if a2.treatmentType ~= Constants.TreatmentType.ChatTimeoutChatAttempt then
            v2 = false

            if a2.treatmentType == Constants.TreatmentType.ChatTimeoutGameJoin then
                v2 = a1.treatmentType == Constants.TreatmentType.ChatTimeoutChatAttempt
            end
        else
            v2 = true

            if a1.treatmentType ~= Constants.TreatmentType.ChatTimeoutGameJoin then
                v2 = false

                if a2.treatmentType == Constants.TreatmentType.ChatTimeoutGameJoin then
                    v2 = a1.treatmentType == Constants.TreatmentType.ChatTimeoutChatAttempt
                end
            end
        end

        v1 = true

        if a2.treatmentType ~= Constants.TreatmentType.ChatTimeoutChatAttempt then
            v1 = a2.treatmentType == Constants.TreatmentType.ChatTimeoutGameJoin
        end

        v6 = v5 and v1 or v2
    end

    v2 = false

    if u27 then
        v2 = a2.treatmentType == Constants.TreatmentType.ChatNudgeToast and v5
    end

    v1 = false

    if u39 then
        v1 = a2.treatmentType == Constants.TreatmentType.ChatNudgeDialog and v5
    end

    local v7 = false

    if u45 then
        v7 = a2.treatmentType == Constants.TreatmentType.ChatTimeoutDialog and v5
    end

    local v8 = if v6 then v4 else if v2 then v4 else if v1 then v4 else v7 and v4

    if type == UIStateActions.ToggleNotificationDialog and not v8 then
        v3.isShown = a2.isShown
        v3.treatmentType = a2.treatmentType
        local detail = a2.detail or {}
        v3.detail = detail
        v3.endTime = a2.endTime or 0
        v3.dispatchTimestamp = a2.dispatchTimestamp

        return v3
    end

    if v8 then
        print("Chat intervention UI treatment rate limited: ", a2.treatmentType)
    end

    return a1
end