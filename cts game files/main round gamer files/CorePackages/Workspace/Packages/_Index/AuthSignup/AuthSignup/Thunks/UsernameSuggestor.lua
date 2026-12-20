-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Thunks.UsernameSuggestor
-- Decompile time: 1.73 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local PostUsernameSuggestions = require(AuthSignup.Requests.PostUsernameSuggestions)
local Promise = require(Parent.Promise)
local StatusCodes = (require(Parent.Http)).StatusCodes

return {
    suggestUsernames = function(a1, a2, a3, a4) -- Line: 10; upvalues: PostUsernameSuggestions (val), Promise (val), StatusCodes (val)
        return (PostUsernameSuggestions(a1, a2, a3)):andThen(
            function(a1) -- Line: 11; upvalues: Promise (upval)
                if a1 ~= nil and a1.responseBody ~= nil then
                    return Promise.resolve({
                        shouldUpdateState = true,
                        didGenerate = a1.responseBody.didGenerateNewUsername,
                        suggestions = a1.responseBody.suggestedUsernames,
                    })
                end

                return Promise.reject()
            end,
            function(a1) -- Line: 22; upvalues: Promise (upval), StatusCodes (upval)
                return Promise.resolve({
                    didGenerate = false,
                    shouldUpdateState = a1.StatusCode ~= StatusCodes.TOO_MANY_REQUESTS,
                    suggestions = {},
                })
            end
        )
    end,
}