-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityVerification.IdentityVerification.Hooks.usePollIDVStatus
-- Decompile time: 4.13 ms

local Parent = script:FindFirstAncestor("IdentityVerification").Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local IDVApiProvider = require(script.Parent.Parent.Utils.IDVApiProvider)
local Enums = require(script.Parent.Parent.Common.Enums)
local IDVSessionStatusEnum = Enums.IDVSessionStatusEnum
local IDVSessionErrorEnum = Enums.IDVSessionErrorEnum
local GetFIntIDVPollDelay = require(script.Parent.Parent.Flags.GetFIntIDVPollDelay)
local GetFIntIDVMaxRetries = require(script.Parent.Parent.Flags.GetFIntIDVMaxRetries)
local GetFFlagIDVGuardStartPollingAfterUnmount = require(script.Parent.Parent.Flags.GetFFlagIDVGuardStartPollingAfterUnmount)
local u50 = GetFIntIDVPollDelay()
local u52 = GetFIntIDVMaxRetries()
local u54 = GetFFlagIDVGuardStartPollingAfterUnmount()

local function isFailure(a1) -- Line: 31; upvalues: IDVSessionStatusEnum (val); types: a1: number
    local v1 = true

    if a1 ~= IDVSessionStatusEnum.RequiresManualReview then
        v1 = true

        if a1 ~= IDVSessionStatusEnum.RequiresRetry then
            v1 = a1 == IDVSessionStatusEnum.Expired
        end
    end

    return v1
end

return function(a1)
    -- Line: 37
    -- upvalues: u52 (val), u50 (val), React (val), IDVSessionStatusEnum (val), IDVApiProvider (val)
    -- upvalues: IDVSessionErrorEnum (val), Promise (val), u54 (val)
    -- types: a1: table
    local retries = a1.retries

    if not retries then
        retries = u52
    end

    local delay = a1.delay

    if not delay then
        delay = u50
    end

    local onStatusUpdate = a1.onStatusUpdate
    local u8 = nil
    local v1 = {delay, onStatusUpdate}
    u8 = React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 44
            -- upvalues: IDVSessionStatusEnum (upval), IDVApiProvider (upval), onStatusUpdate (val)
            -- upvalues: IDVSessionErrorEnum (upval), delay (val), u8 (ref)
            -- types: a1: string, a2: number
            if a2 == 0 then
                a4({sessionStatus = IDVSessionStatusEnum.Expired})
                return
            end

            ;((IDVApiProvider.getVerifiedStatus(a1)):andThen(function(a1_2)
                -- Line: 51
                -- upvalues: onStatusUpdate (upval), a2 (val), IDVSessionStatusEnum (upval), IDVSessionErrorEnum (upval)
                -- upvalues: a4 (val), a3 (val), delay (upval), u8 (upval), a1 (val)
                local isVerified = a1_2.isVerified
                local sessionStatus = a1_2.sessionStatus
                local sessionErrorCode = a1_2.sessionErrorCode
                local ageEstimationNextStep = a1_2.ageEstimationNextStep

                if onStatusUpdate then
                    onStatusUpdate({sessionStatus = sessionStatus, retriesLeft = a2})
                end

                if isVerified and sessionStatus == IDVSessionStatusEnum.Stored then
                    if sessionErrorCode == IDVSessionErrorEnum.UnknownError
                        and ageEstimationNextStep == nil then
                        return a4({sessionStatus = IDVSessionStatusEnum.Failure})
                    end

                    return a3()
                end

                local v1 = true

                if sessionStatus ~= IDVSessionStatusEnum.RequiresManualReview then
                    v1 = true

                    if sessionStatus ~= IDVSessionStatusEnum.RequiresRetry then
                        v1 = sessionStatus == IDVSessionStatusEnum.Expired
                    end
                end

                if v1 then
                    a4({sessionStatus = sessionStatus})
                    return
                end

                task.spawn(function()
                    -- Line: 71
                    -- upvalues: delay (upval), u8 (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval)
                    task.wait(delay)

                    if u8 then
                        u8(a1, a2 - 1, a3, a4)
                    end
                end)
            end)):catch(function(a1) -- Line: 79; upvalues: a4 (val), IDVSessionStatusEnum (upval)
                a4({sessionStatus = IDVSessionStatusEnum.RequiresRetry})
            end)
        end,
        v1
    )
    v1 = {u8, retries}

    return (React.useCallback(
        function(a1) -- Line: 84; upvalues: Promise (upval), u54 (upval), u8 (ref), retries (val)
            return Promise.new(function(a1_2, a2)
                -- Line: 85
                -- upvalues: u54 (upval), u8 (upval), a1 (val), retries (upval)
                if not u54 or u8 then
                    u8(a1, retries, a1_2, a2)
                    return
                end

                a1_2()
            end)
        end,
        v1
    )),
        (React.useCallback(
            function() -- Line: 98; upvalues: u8 (ref)
                u8 = nil
            end,
            {}
        ))
end