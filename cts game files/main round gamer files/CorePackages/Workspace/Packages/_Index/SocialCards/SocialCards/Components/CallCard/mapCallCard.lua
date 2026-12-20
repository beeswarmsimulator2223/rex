-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.mapCallCard
-- Decompile time: 2.39 ms

local Parent = (script:FindFirstAncestor("SocialCards")).Parent
local IconName = require(Parent.Foundation).Enums.IconName
local CallCardStatus = require(script.Parent.CallCardStatus)

local function formatDuration(a1) -- Line: 36; types: a1: number
    if a1 >= 60 then
        return (("%* min"):format((math.floor(a1 / 60))))
    end

    return (("%* sec"):format(a1))
end

return function(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: CallCardStatus (val), IconName (val)
    -- types: a1: table, a2: function?, a3: function?, a4: function?
    local v1, v2
    local v3 = true

    if a1.status ~= CallCardStatus.Ringing then
        v3 = a1.status == CallCardStatus.Active
    end

    local PhoneArrowDiagonalUp = if not a1.isInitiator then
        IconName.PhoneArrowDiagonalDown
    else
        IconName.PhoneArrowDiagonalUp
    local v4 = "Voice call"

    if v3 then
        v1 = "Ringing"
        v2 = if not a1.isInitiator then a2 else nil
    elseif a1.status == CallCardStatus.Ongoing then
        v1 = "Ongoing"
        v2 = a4
    else
        if a1.status == CallCardStatus.Answered or a1.status == CallCardStatus.Ended then
            if a1.durationSeconds == nil then
                v1 = nil
            else
                local durationSeconds = a1.durationSeconds
                v1 = if not (durationSeconds >= 60) then
                    ("%* sec"):format(durationSeconds)
                else
                    ("%* min"):format((math.floor(durationSeconds / 60)))
            end
        elseif not a1.isInitiator then
            v4 = "Missed voice call"
            v1 = "Tap to call back"
        else
            v1 = "No answer"
        end

        v2 = a3
    end

    return {
        icon = PhoneArrowDiagonalUp,
        title = v4,
        description = v1,
        isRinging = v3,
        onActivated = v2,
    }
end