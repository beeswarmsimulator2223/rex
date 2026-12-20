-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.CloudClientServiceAdapter
-- Decompile time: 3.05 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local Promise = require(Parent.Promise)
local FFlagLuaAppCloudClientSyncOfferEligibility = require(CloudClientOffer.Flags.FFlagLuaAppCloudClientSyncOfferEligibility)

local function parseReservationError(a1) -- Line: 33
    local v1 = tostring(a1)
    local v2 = string.match(v1, "Ineligible:%s*(%w+)")

    if v2 then
        return {kind = "Ineligible", reason = v2}
    end

    return {kind = "Unavailable", reason = string.match(v1, "Unavailable:%s*(%w+)") or "Unknown"}
end

local function createCloudClientServiceAdapter(a1)
    -- Line: 42
    -- upvalues: Promise (val), FFlagLuaAppCloudClientSyncOfferEligibility (val), parseReservationError (val)
    return {
        checkEligibility = function(a1_2)
            -- Line: 43
            -- upvalues: Promise (upval), FFlagLuaAppCloudClientSyncOfferEligibility (upval), a1 (val)
            -- upvalues: parseReservationError (upval)
            -- types: a1_2: table
            return Promise.new(function(a1_3, a2)
                -- Line: 44
                -- upvalues: FFlagLuaAppCloudClientSyncOfferEligibility (upval), a1 (upval), a1_2 (val)
                -- upvalues: parseReservationError (upval)
                local success, err = pcall(function()
                    -- Line: 45
                    -- upvalues: FFlagLuaAppCloudClientSyncOfferEligibility (upval), a1 (upval), a1_2 (upval)
                    if FFlagLuaAppCloudClientSyncOfferEligibility then
                        return a1:CheckOfferEligibility(a1_2.kind)
                    end

                    return a1:CheckOfferEligibilityAsync(a1_2.kind)
                end)

                if success then
                    a1_3(err == true)
                    return
                end

                a2((parseReservationError(err)))
            end)
        end,
        makeReservation = function(a1_2, a2)
            -- Line: 60
            -- upvalues: Promise (upval), a1 (val), parseReservationError (upval)
            -- types: a1_2: string, a2: table
            return Promise.new(function(a1_3, a2_2)
                -- Line: 61
                -- upvalues: a1_2 (val), a1 (upval), a2 (val), parseReservationError (upval)
                local u4 = tonumber(a1_2)

                if u4 == nil then
                    a2_2({kind = "Unavailable", reason = "InvalidPlaceId"})
                    return
                end

                local success, err = pcall(function() -- Line: 67; upvalues: a1 (upval), u4 (val), a2 (upval)
                    return a1:MakeOfferReservationAsync(u4, a2.kind)
                end)

                if success and type(err) == "string" and err ~= "" then
                    a1_3(err)
                    return
                end

                a2_2((parseReservationError(err)))
            end)
        end,
        releaseReservation = function(a1_2) -- Line: 78; upvalues: a1 (val); types: a1_2: string
            pcall(function() -- Line: 79; upvalues: a1 (upval), a1_2 (val)
                a1:ReleaseReservation(a1_2)
            end)
        end,
        reportDecision = function(a1_2, a2) -- Line: 84; upvalues: a1 (val); types: a1_2: string, a2: string
            pcall(function() -- Line: 85; upvalues: a1 (upval), a1_2 (val), a2 (val)
                a1:ReportOfferDecision(a1_2, a2)
            end)
        end,
        onReservationExpired = function(a1_2) -- Line: 90; upvalues: a1 (val); types: a1_2: function
            local success, err = pcall(function() -- Line: 91; upvalues: a1 (upval), a1_2 (val)
                return a1.ReservationExpired:Connect(a1_2)
            end)

            if success then
                return err
            end

            return {
                Disconnect = function() -- Line: 98
                end,
            }
        end,
    }
end

return {
    createCloudClientServiceAdapter = createCloudClientServiceAdapter,
    getCloudClientServiceAdapter = function() -- Line: 111; upvalues: createCloudClientServiceAdapter (val)
        local success, err = pcall(function() -- Line: 112
            return game:GetService("CloudClientService")
        end)
        return (createCloudClientServiceAdapter(if not success then nil else err))
    end,
    parseReservationError = parseReservationError,
}