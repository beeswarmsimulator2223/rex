-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.TestUtils.createFakeCloudClientService
-- Decompile time: 2.12 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local Promise = require(Parent.Promise)

require(CloudClientOffer.CloudClientServiceAdapter)

local function createDeferred() -- Line: 38; upvalues: Promise (val)
    local u0 = {}
    return Promise.new(function(a1, a2) -- Line: 40; upvalues: u0 (val)
        u0.resolve = a1
        u0.reject = a2
    end), u0
end

return function() -- Line: 47; upvalues: Promise (val)
    local u0 = {}
    local u1 = {}
    local u2 = {}
    local u3 = {}
    local u4 = {}

    return {
        adapter = {
            checkEligibility = function(a1) -- Line: 55; upvalues: Promise (upval), u0 (val)
                local u1 = {}
                local v1 = Promise.new(function(a1, a2) -- Line: 40; upvalues: u1 (val)
                    u1.resolve = a1
                    u1.reject = a2
                end)
                local v2 = u1

                table.insert(
                    u0,
                    {kind = a1.kind, resolve = v2.resolve, reject = v2.reject}
                )

                return v1
            end,
            makeReservation = function(a1, a2) -- Line: 64; upvalues: Promise (upval), u1 (val); types: a1: string
                local u2 = {}
                local v1 = Promise.new(function(a1, a2) -- Line: 40; upvalues: u2 (val)
                    u2.resolve = a1
                    u2.reject = a2
                end)
                local v2 = u2

                table.insert(
                    u1,
                    {
                        placeId = a1,
                        kind = a2.kind,
                        resolve = v2.resolve,
                        reject = v2.reject,
                    }
                )

                return v1
            end,
            releaseReservation = function(a1) -- Line: 74; upvalues: u2 (val); types: a1: string
                table.insert(u2, a1)
            end,
            reportDecision = function(a1, a2) -- Line: 77; upvalues: u3 (val), u2 (val); types: a1: string
                table.insert(
                    u3,
                    {
                        reservationToken = a1,
                        decision = a2,
                        wasReleased = table.find(u2, a1) ~= nil,
                    }
                )
            end,
            onReservationExpired = function(a1) -- Line: 84; upvalues: u4 (val); types: a1: function
                u4[a1] = true
                return {
                    Disconnect = function() -- Line: 87; upvalues: u4 (upval), a1 (val)
                        u4[a1] = nil
                    end,
                }
            end,
        },
        eligibilityChecks = u0,
        reservations = u1,
        releasedTokens = u2,
        reportedDecisions = u3,
        getExpiredListenerCount = function() -- Line: 94; upvalues: u4 (val)
            local v1 = 0

            for i in u4 do
                v1 = v1 + 1
            end

            return v1
        end,
        fireReservationExpired = function(a1) -- Line: 102; upvalues: u4 (val); types: a1: string
            for i in table.clone(u4) do
                i(a1)
            end
        end,
    }
end