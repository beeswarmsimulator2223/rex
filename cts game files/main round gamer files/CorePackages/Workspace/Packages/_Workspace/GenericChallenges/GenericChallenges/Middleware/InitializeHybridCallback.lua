-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.InitializeHybridCallback
-- Decompile time: 2.71 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local BuildHybridCallback = require(script.Parent.BuildHybridCallback)

require(script.Parent.ChallengeWebView)

local ChallengeError = require(script.Parent.ChallengeError)
local completionDataToRawHeaders = require(GenericChallenges.Utils.completionDataToRawHeaders)
local Parent = GenericChallenges.Parent

require(Parent.LuauPolyfill)

local ErrorKind = require(GenericChallenges.Types.ErrorKind)
local BuildCredentialsProtocolHook = require(script.Parent.Hooks.BuildCredentialsProtocolHook)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 25
    -- upvalues: BuildHybridCallback (val), BuildCredentialsProtocolHook (val), ChallengeError (val), ErrorKind (val)
    -- upvalues: completionDataToRawHeaders (val)
    -- types: a1: string, a2: string, a4: function, a6: function, a7: function
    return BuildHybridCallback({
        Hooks = {BuildCredentialsProtocolHook()},
        OnChallengeLoadFailed = function(a1)
            -- Line: 37
            -- upvalues: a5 (val), a7 (val), ChallengeError (upval), ErrorKind (upval), a2 (val), a3 (val)
            -- types: a1: table
            if a5 ~= nil then
                a5()
            end

            a7(
                ChallengeError.new(
                    ErrorKind.LoadFailed,
                    {challengeType = a2}
                )
            )

            a3:close()
        end,
        OnChallengeInvalidated = function(a1)
            -- Line: 46
            -- upvalues: a5 (val), a7 (val), ChallengeError (upval), ErrorKind (upval), a3 (val)
            -- types: a1: table
            if a5 ~= nil and a1.data ~= nil then
                a5(a1.data)
            end

            a7(ChallengeError.new(ErrorKind.Invalidated, a1.data))
            a3:close()
        end,
        OnChallengeDisplayed = function(a1) -- Line: 53; upvalues: a3 (val); types: a1: table
            a3:setVisible(true)
        end,
        OnChallengeCompleted = function(a1_2)
            -- Line: 56
            -- upvalues: a6 (val), a4 (val), completionDataToRawHeaders (upval), a1 (val), a3 (val)
            -- types: a1_2: table
            if a1_2.data ~= nil
                and a1_2.data.challengeType ~= nil
                and a1_2.data.metadata ~= nil then
                a6(
                    a4(
                        completionDataToRawHeaders({
                            challengeId = a1,
                            challengeType = a1_2.data.challengeType,
                            metadata = a1_2.data.metadata,
                        })
                    )
                )
            end

            a3:close()
        end,
    })
end