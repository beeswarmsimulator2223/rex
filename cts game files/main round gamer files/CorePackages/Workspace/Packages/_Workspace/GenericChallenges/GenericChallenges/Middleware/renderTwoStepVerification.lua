-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.renderTwoStepVerification
-- Decompile time: 3.46 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeType = require(GenericChallenges.Types.ChallengeType)

require(GenericChallenges.Types.TwoStepVerificationActionType)

local RenderChallenge = require(script.Parent.RenderChallenge)

return function(a1) -- Line: 30; upvalues: RenderChallenge (val), ChallengeType (val); types: a1: table
    local callbacks = a1.callbacks
    local onLoadFailed = callbacks.onLoadFailed

    if not onLoadFailed then
        onLoadFailed = callbacks.onInvalidated
    end

    local renderChallenge = a1.renderChallenge or RenderChallenge
    local u7 = false

    local function settleOnce() -- Line: 37; upvalues: u7 (ref)
        if u7 then
            return false
        end

        u7 = true

        return true
    end

    renderChallenge({
        title = a1.title or "Authentication.Login.Label.TwoStepVerification",
        challengeType = ChallengeType.TwoStepVerification,
        challengeParameters = {
            actionType = a1.actionType,
            challengeId = a1.challengeId,
            userId = tostring(a1.userId),
            allowRememberDevice = a1.allowRememberDevice == true,
            clientSupports2svRecovery = a1.clientSupports2svRecovery == true,
        },
        callbacks = {
            OnChallengeCompleted = function(a1) -- Line: 56; upvalues: u7 (ref), callbacks (val)
                local v1

                if not u7 then
                    u7 = true
                    v1 = true
                else
                    v1 = false
                end

                if not v1 then
                    return
                end

                local data = if typeof(a1) ~= "table" then nil else a1.data
                local verificationToken = if typeof(data) ~= "table" then
                    nil
                else
                    data.verificationToken

                if typeof(verificationToken) == "string" and verificationToken ~= "" then
                    callbacks.onVerified(verificationToken, data.rememberDevice == true)
                    return
                end

                callbacks.onInvalidated()
            end,
            OnChallengeAbandoned = function() -- Line: 68; upvalues: u7 (ref), callbacks (val)
                local v1

                if not u7 then
                    u7 = true
                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    callbacks.onAbandoned()
                end
            end,
            OnChallengeInvalidated = function(a1) -- Line: 73; upvalues: u7 (ref), callbacks (val)
                local v1

                if not u7 then
                    u7 = true
                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    callbacks.onInvalidated()
                end
            end,
            OnChallengeLoadFailed = function(a1) -- Line: 78; upvalues: u7 (ref), onLoadFailed (val)
                local v1

                if not u7 then
                    u7 = true
                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    onLoadFailed()
                end
            end,
        },
    })
end