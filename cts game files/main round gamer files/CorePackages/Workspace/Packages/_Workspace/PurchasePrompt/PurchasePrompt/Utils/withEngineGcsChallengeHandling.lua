-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.withEngineGcsChallengeHandling
-- Decompile time: 13.67 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Cryo = require(Parent.Cryo)
local Promise = require(Parent.Promise)
local GenericChallenges = require(Parent.GenericChallenges)
local Middleware = GenericChallenges.Middleware
local ChallengeRequestWrapper = Middleware.ChallengeRequestWrapper
local ChallengeError = Middleware.ChallengeError
local ErrorKind = GenericChallenges.Types.ErrorKind
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise_2 = require(PurchasePrompt.Promise)
local reportEngineGcsChallenge = require(PurchasePrompt.Telemetry.reportEngineGcsChallenge)

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: reportEngineGcsChallenge (val), Cryo (val), Promise (val), ChallengeRequestWrapper (val)
    -- upvalues: Promise_2 (val), ChallengeError (val), ErrorKind (val), PurchaseError (val)
    -- types: a1: table?, a2: function
    local u7 = ChallengeRequestWrapper(
        function(a1_2, a2_2, a3)
            -- Line: 37
            -- upvalues: reportEngineGcsChallenge (upval), Cryo (upval), a1 (val), Promise (upval), a2 (val)
            -- types: a1_2: string, a2_2: string, a3: table?
            local headers = a3

            if headers then
                headers = a3.headers
            end

            if headers then
                reportEngineGcsChallenge("Solved", headers["rblx-challenge-type"])
            end

            local u20 = Cryo.Dictionary.join(
                a1 or {},
                {ReturnGcsChallenge = true, GcsChallengeHeaders = headers}
            )

            return (Promise.new(function(a1, a2_2)
                -- Line: 48
                -- upvalues: a2 (upval), u20 (val), reportEngineGcsChallenge (upval), headers (val)
                task.spawn(function()
                    -- Line: 49
                    -- upvalues: a2 (upval), u20 (upval), a2_2 (val), reportEngineGcsChallenge (upval), headers (upval)
                    -- upvalues: a1 (val)
                    local success, err = pcall(a2, u20)

                    if not success then
                        a2_2(err)
                        return
                    end

                    if type(err) == "table" and err.gcsChallenge ~= nil then
                        local Headers = err.gcsChallenge.Headers
                        local v1 = reportEngineGcsChallenge
                        local v2 = Headers and Headers["rblx-challenge-type"]

                        v1(if not headers then "Shown" else "ChallengedAgain", v2)
                        a2_2(err.gcsChallenge)

                        return
                    end

                    a1(err)
                end)
            end))
        end,
        a3
    )
    return Promise_2.new(function(a1, a2)
        -- Line: 71
        -- upvalues: u7 (val), ChallengeError (upval), ErrorKind (upval), reportEngineGcsChallenge (upval)
        -- upvalues: PurchaseError (upval)
        (u7(
            "",
            "POST",
            {}
        )):andThen(
            a1,
            function(a1)
                -- Line: 72
                -- upvalues: ChallengeError (upval), a2 (val), ErrorKind (upval), reportEngineGcsChallenge (upval)
                -- upvalues: PurchaseError (upval)
                if not ChallengeError.match(a1) then
                    a2(a1)
                    return
                end

                local v1 = false

                if a1.kind == ErrorKind.Invalidated then
                    local data = a1.data and a1.data.errorCode
                    v1 = not data
                end

                reportEngineGcsChallenge(if not v1 then "Failed" else "Cancelled", a1.data and a1.data.challengeType)
                a2(if not v1 then a1 else PurchaseError.ChallengeCancelled)
            end
        )
    end)
end