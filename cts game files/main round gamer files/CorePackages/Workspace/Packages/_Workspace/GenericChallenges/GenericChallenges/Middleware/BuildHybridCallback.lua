-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.BuildHybridCallback
-- Decompile time: 2.94 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local JavascriptHybrid = require(GenericChallenges.Types.JavascriptHybrid)
local HttpService = game:GetService("HttpService")

return function(a1) -- Line: 29; upvalues: HttpService (val), JavascriptHybrid (val); types: a1: table
    return function(a1_2)
        -- Line: 30
        -- upvalues: HttpService (upval), JavascriptHybrid (upval), a1 (val)
        -- types: a1_2: string
        local v1 = HttpService:JSONDecode(a1_2)

        if v1.moduleID == JavascriptHybrid.Module.Navigation
            and v1.functionName == JavascriptHybrid.Function.navigateToFeature
            and v1.params
            and v1.params.params then
            local params = v1.params.params

            if params.feature == JavascriptHybrid.Feature.ChallengeParsed
                and params.data.parsed == false then
                a1.OnChallengeLoadFailed(params)
                return
            end

            if params.feature == JavascriptHybrid.Feature.ChallengeInitialized
                and params.data.initialized == false then
                a1.OnChallengeLoadFailed(params)
                return
            end

            if a1.Hooks ~= nil then
                for i, j in a1.Hooks do
                    if j(params) then
                        return
                    end
                end
            end

            if params.feature ~= JavascriptHybrid.Feature.ChallengeCompleted then
                if params.feature == JavascriptHybrid.Feature.ChallengeInvalidated then
                    a1.OnChallengeInvalidated(params)
                    return
                end

                if v1.params.params.feature
                        == JavascriptHybrid.Feature.ChallengeDisplayed
                    and a1.OnChallengeDisplayed ~= nil then
                    a1.OnChallengeDisplayed(params)
                end

                return
            end

            if params.data ~= nil then
                a1.OnChallengeCompleted(params)
                return
            end

            if a1.OnChallengeAbandoned ~= nil then
                a1.OnChallengeAbandoned()
                return
            end

            a1.OnChallengeLoadFailed(params)
        end
    end
end