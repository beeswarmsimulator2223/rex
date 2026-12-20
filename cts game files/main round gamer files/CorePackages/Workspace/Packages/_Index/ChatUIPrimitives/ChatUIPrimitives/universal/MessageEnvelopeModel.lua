-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageEnvelopeModel
-- Decompile time: 0.89 ms

require(script.Parent.Types)
return {
    incoming = function(a1) -- Line: 16
        return {direction = "incoming", stableId = a1.id, payload = {kind = "message", message = a1}}
    end,
    sending = function(a1, a2, a3, a4) -- Line: 27; types: a1: string, a4: number
        return {
            direction = "outgoing",
            stableId = a1,
            payload = {kind = "draft", draft = a2, author = a3},
            delivery = {state = "sending", attemptedAtUnixMilliseconds = a4},
        }
    end,
    acknowledged = function(a1, a2, a3) -- Line: 48; types: a3: number
        return {
            direction = "outgoing",
            stableId = a1.stableId,
            payload = {kind = "message", message = a2},
            delivery = {
                state = "acknowledged",
                attemptedAtUnixMilliseconds = a1.delivery.attemptedAtUnixMilliseconds,
                resolvedAtUnixMilliseconds = a3,
            },
        }
    end,
    failed = function(a1, a2) -- Line: 68; types: a2: number
        return {
            direction = "outgoing",
            stableId = a1.stableId,
            payload = a1.payload,
            delivery = {
                state = "failed",
                attemptedAtUnixMilliseconds = a1.delivery.attemptedAtUnixMilliseconds,
                resolvedAtUnixMilliseconds = a2,
            },
        }
    end,
}