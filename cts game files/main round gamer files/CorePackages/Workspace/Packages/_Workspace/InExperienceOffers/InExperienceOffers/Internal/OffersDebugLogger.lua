-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Internal.OffersDebugLogger
-- Decompile time: 3.27 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local Parent = InExperienceOffers.Parent
local Promise = require(Parent.Promise)
local FFlagEnableOffersDebugLogging = require(InExperienceOffers.Flags.FFlagEnableOffersDebugLogging)

return {
    log = function(a1) -- Line: 9; upvalues: FFlagEnableOffersDebugLogging (val); types: a1: string
        if FFlagEnableOffersDebugLogging then
            print("[OffersDebug]", a1)
        end
    end,
    logLazy = function(a1) -- Line: 17; upvalues: FFlagEnableOffersDebugLogging (val); types: a1: function
        if FFlagEnableOffersDebugLogging then
            print("[OffersDebug]", a1())
        end
    end,
    startTimer = function() -- Line: 26; upvalues: FFlagEnableOffersDebugLogging (val)
        if FFlagEnableOffersDebugLogging then
            return os.clock()
        end

        return nil
    end,
    logElapsed = function(a1, a2) -- Line: 33; upvalues: FFlagEnableOffersDebugLogging (val); types: a1: string, a2: number?
        if FFlagEnableOffersDebugLogging and a2 ~= nil then
            print("[OffersDebug]", a1, string.format("(%.3fs)", os.clock() - a2))
        end
    end,
    logElapsedLazy = function(a1, a2) -- Line: 39; upvalues: FFlagEnableOffersDebugLogging (val); types: a1: function, a2: number?
        if FFlagEnableOffersDebugLogging and a2 ~= nil then
            print("[OffersDebug]", a1(), string.format("(%.3fs)", os.clock() - a2))
        end
    end,
    tracePromise = function(a1, a2) -- Line: 52; upvalues: FFlagEnableOffersDebugLogging (val), Promise (val); types: a2: table
        if not FFlagEnableOffersDebugLogging then
            return a1
        end

        local v1 = a1

        if a2.onSuccess then
            local onSuccess = a2.onSuccess
            v1 = v1:andThen(function(a1) -- Line: 60; upvalues: onSuccess (val); types: a1: userdata
                onSuccess(a1)
                return a1
            end)
        end

        if a2.onError then
            local onError = a2.onError
            v1 = v1:catch(function(a1) -- Line: 67; upvalues: onError (val), Promise (upval)
                onError(a1)
                return Promise.reject(a1)
            end)
        end

        return v1
    end,
}