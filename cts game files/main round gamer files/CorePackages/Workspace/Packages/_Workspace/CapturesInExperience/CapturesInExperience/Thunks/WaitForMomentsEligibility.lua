-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.WaitForMomentsEligibility
-- Decompile time: 3.48 ms

local Parent = script.Parent.Parent
local CheckMomentsEligibility = require(Parent.Thunks.CheckMomentsEligibility)
local Constants = require(Parent.Constants)
local u18 = if not require(Parent.Flags.FFlagCapturesInExpLazyMomentsEligibility) then
    nil
else
    setmetatable(
        {},
        {__mode = "k"}
    )

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: u18 (val), CheckMomentsEligibility (val), Constants (val)
    -- types: a1: number, a2: number, a3: number?
    return function(a1_2)
        -- Line: 31
        -- upvalues: u18 (upval), a1 (val), a3 (val), CheckMomentsEligibility (upval), a2 (val), Constants (upval)
        local v1 = u18[a1_2] or {}
        u18[a1_2] = v1
        local v2 = v1[a1] or {}
        v1[a1] = v2
        local v3 = if not a3 then nil else v2[a3]

        if v3 and v3.isKnownInTime ~= nil then
            return v3.isKnownInTime
        end

        local v4 = a1_2:dispatch((CheckMomentsEligibility(a1)))
        local u29 = false

        v4:andThen(function() -- Line: 45; upvalues: u29 (ref)
            u29 = true
        end)

        if v3 == nil then
            local v5 = {deadline = os.clock() + a2}
            v3 = v5

            if a3 then
                local v6

                for i, j in v2 do
                    v6 = os.clock() - j.deadline

                    if Constants.CaptureSaveTimeout < v6 then
                        v2[i] = nil
                    end
                end

                v2[a3] = v5
            end
        end

        assert(v3, "wait is set above")

        while v3.isKnownInTime == nil do
            if u29 or not (os.clock() < v3.deadline) then
                break
            end

            task.wait()
        end

        if v3.isKnownInTime == nil then
            v3.isKnownInTime = type((a1_2:getState())[Constants.RoduxKey].MomentsEligibility.byUniverseId[a1])
                == "boolean"
        end

        return v3.isKnownInTime == true
    end
end