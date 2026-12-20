-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.InitExperienceChallengeInterceptor
-- Decompile time: 4.53 ms

local RenderChallenge = require(script.Parent.RenderChallenge)
local RenderNativeChallenge = require(script.Parent.RenderNativeChallenge)
local FFlagEnableRenderNativeChallenge = require(script.Parent.Flags.FFlagEnableRenderNativeChallenge)
local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeType = require(GenericChallenges.Types.ChallengeType)
local decodeChallengeMetadata = require(GenericChallenges.Utils.decodeChallengeMetadata)
local Parent = GenericChallenges.Parent
local Base64 = require(Parent.AuthCommon).Utils.Base64
local HttpService = game:GetService("HttpService")
local GenericChallengeService = game:GetService("GenericChallengeService")
local u50 = game:DefineFastFlag("FFlagEnableMutexOnGenericChallengeInterceptorMount", false)
local u51 = false

function challengeRequiredEventHandler(a1, a2, a3)
    -- Line: 18
    -- upvalues: FFlagEnableRenderNativeChallenge (val), RenderNativeChallenge (val), decodeChallengeMetadata (val)
    -- upvalues: RenderChallenge (val), ChallengeType (val), GenericChallengeService (val), Base64 (val)
    -- upvalues: HttpService (val)
    -- types: a1: string, a2: string, a3: string
    if FFlagEnableRenderNativeChallenge and RenderNativeChallenge.canRenderNativeChallenge(a2) then
        RenderNativeChallenge.render({
            challengeId = a1,
            challengeType = a2,
            challengeMetadata = decodeChallengeMetadata(a3),
        })
        return
    end

    RenderChallenge({
        renderWebViewInModal = true,
        challengeType = ChallengeType.Generic,
        challengeParameters = {genericChallengeId = a1, genericChallengeType = a2, genericChallengeMetadata = a3},
        callbacks = {
            OnChallengeLoadFailed = function(a1_2) -- Line: 39; upvalues: GenericChallengeService (upval), a1 (val)
                GenericChallengeService:SignalChallengeLoaded(a1, false)
            end,
            OnChallengeCompleted = function(a1_2)
                -- Line: 44
                -- upvalues: Base64 (upval), HttpService (upval), GenericChallengeService (upval), a1 (val), a2 (val)
                if a1_2.data.metadata ~= nil then
                    local v1 = Base64.Encode(HttpService:JSONEncode(a1_2.data.metadata))
                    GenericChallengeService:SignalChallengeCompleted(a1, a2, v1)
                end
            end,
            OnChallengeInvalidated = function(a1_2) -- Line: 50; upvalues: GenericChallengeService (upval), a1 (val)
                GenericChallengeService:SignalChallengeInvalidated(a1)
            end,
            OnChallengeAbandoned = function() -- Line: 53; upvalues: GenericChallengeService (upval), a1 (val)
                GenericChallengeService:SignalChallengeAbandoned(a1)
            end,
        },
        onWebViewOpen = function() -- Line: 58; upvalues: GenericChallengeService (upval), a1 (val)
            GenericChallengeService:SignalChallengeLoaded(a1, true)
        end,
    })
end

return function() -- Line: 64; upvalues: u50 (val), u51 (ref), GenericChallengeService (val)
    if not u50 then
        GenericChallengeService.ChallengeRequiredEvent:Connect(challengeRequiredEventHandler)
        return
    end

    if u51 then
        return
    end

    u51 = true
    GenericChallengeService.ChallengeRequiredEvent:Connect(challengeRequiredEventHandler)
end