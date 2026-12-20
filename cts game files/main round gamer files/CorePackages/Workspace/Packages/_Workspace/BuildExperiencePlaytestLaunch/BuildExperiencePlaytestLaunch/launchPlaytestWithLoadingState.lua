-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState
-- Decompile time: 3.21 ms

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local Parent = BuildExperiencePlaytestLaunch.Parent
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local GetPlaytestLoadingStore = require(BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local playtestExperience = require(script.Parent.playtestExperience)
local releaseAnyFocus = require(script.Parent.releaseAnyFocus)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 10
    -- upvalues: GetPlaytestLoadingStore (val), releaseAnyFocus (val), playtestExperience (val)
    -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (val)
    -- types: a1: number, a2: string, a3: boolean?, a4: function?, a5: boolean?, a6: boolean?
    local u7 = GetPlaytestLoadingStore()

    if u7.getIsPlaytestLoadingForPlaceId(a1)() then
        return false
    end

    u7.setPlaytestStatusForPlaceId(a1, "Loading")

    task.defer(function()
        -- Line: 26
        -- upvalues: releaseAnyFocus (upval), playtestExperience (upval), a1 (val), a2 (val), a3 (val), a5 (val)
        -- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (upval), a6 (val), u7 (val), a4 (val)
        local u0 = nil
        local u1 = "experience_launch"

        if not xpcall(
            function()
                -- Line: 29
                -- upvalues: releaseAnyFocus (upval), u1 (ref), playtestExperience (upval), a1 (upval), a2 (upval)
                -- upvalues: a3 (upval), a5 (upval), FFlagLuaAppPlayButtonShowedMaturityRating (upval), a6 (upval)
                -- upvalues: u7 (upval), a4 (upval)
                local v1
                releaseAnyFocus()

                local v2 = playtestExperience
                local v3 = {isTeamTest = a3, isEarlyTesting = a5}

                if not FFlagLuaAppPlayButtonShowedMaturityRating then
                    v1 = nil
                else
                    v1 = a6
                end

                v3.showedMaturityRating = v1

                function v3.onTeleportFailed() -- Line: 35; upvalues: u7 (upval), a1 (upval), a4 (upval)
                    u7.setPlaytestStatusForPlaceId(a1, "Idle")

                    if a4 ~= nil then
                        a4()
                    end
                end

                u1 = v2(a1, a2, v3)
            end,
            function(a1) -- Line: 42; upvalues: u0 (ref)
                u0 = debug.traceback(tostring(a1), 2)
            end
        ) then
            u7.setPlaytestStatusForPlaceId(a1, "Idle")

            if a4 ~= nil then
                a4()
            end

            error(u0 or "Failed to launch playtest", 0)
        end

        if u1 == "teleport_pending" then
            return
        end

        u7.setPlaytestStatusForPlaceId(a1, "Completed")
    end)

    return true
end