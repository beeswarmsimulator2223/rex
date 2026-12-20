-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Denied.mountDeniedChallenge
-- Decompile time: 3.14 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
local React = require(Parent.React)
local DeniedChallenge = require(script.Parent.DeniedChallenge)
local DeniedMetadata = require(script.Parent.DeniedMetadata)
local dismissDefaultLoadingGui = require(script.Parent.Parent.Common.dismissDefaultLoadingGui)
local mountNativeChallenge = require(script.Parent.Parent.Common.mountNativeChallenge)

local function shouldShutdownOnTeardown(a1) -- Line: 28; upvalues: DeniedMetadata (val); types: a1: table
    return a1.prompt == DeniedMetadata.DeniedPrompt.WasmGameJoinRedirect
end

local function shouldUseOpaqueBackdrop(a1) -- Line: 34; upvalues: DeniedMetadata (val); types: a1: table
    return a1.prompt == DeniedMetadata.DeniedPrompt.WasmGameJoinRedirect
end

return function(a1)
    -- Line: 39
    -- upvalues: DeniedMetadata (val), mountNativeChallenge (val), React (val), DeniedChallenge (val)
    -- upvalues: dismissDefaultLoadingGui (val)
    -- types: a1: table
    local u6 = a1.prompt == DeniedMetadata.DeniedPrompt.WasmGameJoinRedirect
    mountNativeChallenge({
        challengeId = a1.challengeId,
        shutdownOnTeardown = u6,
        mount = a1.mount,
        render = function(a1_2)
            -- Line: 45
            -- upvalues: React (upval), DeniedChallenge (upval), a1 (val), DeniedMetadata (upval)
            -- upvalues: dismissDefaultLoadingGui (upval), u6 (val)
            return React.createElement(
                DeniedChallenge,
                {
                    challengeId = a1.challengeId,
                    reason = a1.reason,
                    prompt = a1.prompt,
                    opaqueBackdrop = a1.prompt == DeniedMetadata.DeniedPrompt.WasmGameJoinRedirect,
                    logging = a1.logging,
                    onChallengeLoaded = function(a1_2)
                        -- Line: 52
                        -- upvalues: a1 (upval), dismissDefaultLoadingGui (upval)
                        -- types: a1_2: boolean
                        if a1.onChallengeLoaded then
                            a1.onChallengeLoaded(a1_2)
                        end

                        if a1_2 then
                            dismissDefaultLoadingGui(a1.replicatedFirst)
                        end
                    end,
                    onChallengeAbandoned = function() -- Line: 60; upvalues: a1 (upval), u6 (upval), a1_2 (val)
                        if a1.onChallengeAbandoned and not u6 then
                            a1.onChallengeAbandoned()
                        end

                        a1_2()
                    end,
                }
            )
        end,
    })
end