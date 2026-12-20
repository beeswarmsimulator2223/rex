-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Utils.runUnlessFeatureRestricted
-- Decompile time: 21.00 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent

require(UniversalFeatureRestrictions.Common.AbuseVector)

local featureRestrictionDisplayDirectSignal = require(UniversalFeatureRestrictions.Signals.featureRestrictionDisplayDirectSignal)
local GetModerationDetail = require(UniversalFeatureRestrictions.Http.GetModerationDetail)

require(Parent.ModerationCommon.Types)
require(UniversalFeatureRestrictions.Utils.showFeatureRestrictionDirect)

local u31 = game:DefineFastInt("UFRRunUnlessFeatureRestrictedTimeoutMs", 2000)

local function isNudge(a1) -- Line: 44
    local punishmentTypeDescription = a1.punishmentTypeDescription
    local v1 = false

    if type(punishmentTypeDescription) == "string" then
        v1 = string.find(punishmentTypeDescription:lower(), "nudge", 1, true) ~= nil
    end

    return v1
end

local function expectsAcknowledgement(a1) -- Line: 50
    local interventionId = a1.interventionId
    local v1 = false

    if a1.acknowledgeable == true then
        v1 = false

        if type(interventionId) == "string" then
            v1 = interventionId ~= ""
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 62
    -- upvalues: featureRestrictionDisplayDirectSignal (val), GetModerationDetail (val), u31 (val)
    -- types: a2: table
    local u2 = false
    local u3 = false
    local u4 = nil

    local function setPhase(a1) -- Line: 67; upvalues: a2 (val); types: a1: string
        if a2.onPhaseChanged then
            a2.onPhaseChanged(a1)
        end
    end

    local function settle() -- Line: 73; upvalues: u3 (ref), a2 (val)
        if u3 then
            return
        end

        u3 = true

        if a2.onPhaseChanged then
            a2.onPhaseChanged("Settled")
        end
    end

    local function proceed(a1) -- Line: 84; upvalues: u2 (ref), a2 (val); types: a1: string
        if u2 then
            return
        end

        u2 = true
        task.spawn(function() -- Line: 89; upvalues: a2 (upval), a1 (val)
            a2.onProceed(a1)
        end)
    end

    local function restrict(a1) -- Line: 94; upvalues: u2 (ref), a2 (val); types: a1: string
        if u2 then
            return
        end

        u2 = true
        local onRestricted = a2.onRestricted

        if onRestricted then
            task.spawn(function() -- Line: 101; upvalues: onRestricted (val), a1 (val)
                onRestricted(a1)
            end)
        end
    end

    local function failOpen() -- Line: 107; upvalues: u3 (ref), a2 (val), u2 (ref)
        if not u3 then
            u3 = true

            if a2.onPhaseChanged then
                a2.onPhaseChanged("Settled")
            end
        end

        if u2 then
            return
        end

        u2 = true
        local spawn = task.spawn
        local u11 = "CheckFailed"

        spawn(function() -- Line: 89; upvalues: a2 (upval), u11 (val)
            a2.onProceed(u11)
        end)
    end

    local function showDialog(a1_2)
        -- Line: 112
        -- upvalues: a2 (val), u3 (ref), u2 (ref), featureRestrictionDisplayDirectSignal (upval), a1 (val)
        local punishmentTypeDescription = a1_2.punishmentTypeDescription
        local u15 = false

        if type(punishmentTypeDescription) == "string" then
            u15 = string.find(punishmentTypeDescription:lower(), "nudge", 1, true) ~= nil
        end

        local u27 = u15

        if u27 then
            local interventionId = a1_2.interventionId
            u27 = false

            if a1_2.acknowledgeable == true then
                u27 = false

                if type(interventionId) == "string" then
                    u27 = interventionId ~= ""
                end
            end
        end

        local u28 = false
        local u29 = false
        local u30 = nil

        local function evaluate()
            -- Line: 120
            -- upvalues: u28 (ref), u29 (ref), u27 (val), u30 (ref), a2 (upval), u3 (upval), u15 (val), u2 (upval)
            if not u28 then
                return
            end

            if u29 and u27 and u30 == nil then
                if a2.onPhaseChanged then
                    a2.onPhaseChanged("Acknowledging")
                end

                return
            end

            if not u3 then
                u3 = true

                if a2.onPhaseChanged then
                    a2.onPhaseChanged("Settled")
                end
            end

            if not u15 then
                if u2 then
                    return
                end

                u2 = true
                local onRestricted = a2.onRestricted

                if not onRestricted then
                    return
                end

                local spawn = task.spawn
                local u24 = "ActiveRestriction"

                spawn(function() -- Line: 101; upvalues: onRestricted (val), u24 (val)
                    onRestricted(u24)
                end)

                return
            end

            if u30 == "Succeeded" then
                if u2 then
                    return
                end

                u2 = true
                local spawn_2 = task.spawn
                local u31 = "Nudged"

                spawn_2(function() -- Line: 89; upvalues: a2 (upval), u31 (val)
                    a2.onProceed(u31)
                end)

                return
            end

            if u30 == "Failed" then
                if u2 then
                    return
                end

                u2 = true
                local onRestricted_2 = a2.onRestricted

                if not onRestricted_2 then
                    return
                end

                local spawn_3 = task.spawn
                local u40 = "NudgeAcknowledgementFailed"

                spawn_3(function() -- Line: 101; upvalues: onRestricted_2 (val), u40 (val)
                    onRestricted_2(u40)
                end)

                return
            end

            if u29 then
                if u2 then
                    return
                end

                u2 = true
                local spawn_5 = task.spawn
                local u55 = "Nudged"

                spawn_5(function() -- Line: 89; upvalues: a2 (upval), u55 (val)
                    a2.onProceed(u55)
                end)

                return
            end

            if u2 then
                return
            end

            u2 = true
            local onRestricted_3 = a2.onRestricted

            if not onRestricted_3 then
                return
            end

            local spawn_4 = task.spawn
            local u49 = "NudgeDismissedUnacknowledged"

            spawn_4(function() -- Line: 101; upvalues: onRestricted_3 (val), u49 (val)
                onRestricted_3(u49)
            end)
        end

        local u40 = table.clone(
            a2.dialogOptions or {}
        )
        local onAcknowledgementSuccess = u40.onAcknowledgementSuccess
        local onAcknowledgementFailure = u40.onAcknowledgementFailure

        function u40.onAcknowledgementSuccess()
            -- Line: 146
            -- upvalues: u30 (ref), evaluate (val), onAcknowledgementSuccess (val)
            u30 = "Succeeded"
            evaluate()

            if onAcknowledgementSuccess then
                onAcknowledgementSuccess()
            end
        end

        function u40.onAcknowledgementFailure()
            -- Line: 153
            -- upvalues: u30 (ref), evaluate (val), onAcknowledgementFailure (val)
            u30 = "Failed"
            evaluate()

            if onAcknowledgementFailure then
                onAcknowledgementFailure()
            end
        end

        local u47 = false
        local success, err = pcall(function()
            -- Line: 164
            -- upvalues: featureRestrictionDisplayDirectSignal (upval), a1 (upval), a1_2 (val), u40 (val), u47 (ref)
            -- upvalues: u28 (ref), u29 (ref), evaluate (val)
            featureRestrictionDisplayDirectSignal:fire({
                abuseVector = a1,
                moderationDetail = a1_2,
                options = u40,
                onHandled = function() -- Line: 169; upvalues: u47 (upval)
                    u47 = true
                end,
                onClosed = function(a1) -- Line: 172; upvalues: u28 (upval), u29 (upval), evaluate (upval); types: a1: boolean
                    if u28 then
                        return
                    end

                    u28 = true
                    u29 = a1

                    evaluate()
                end,
            })
        end)

        if not success then
            warn((("runUnlessFeatureRestricted: a listener failed while showing the dialog: %*"):format(err)))
        end

        if u47 then
            if a2.onPhaseChanged then
                a2.onPhaseChanged("ShowingDialog")
            end

            evaluate()

            return
        end

        if not u3 then
            u3 = true

            if a2.onPhaseChanged then
                a2.onPhaseChanged("Settled")
            end
        end

        if not u2 then
            u2 = true
            local spawn = task.spawn
            local u75 = "CheckFailed"

            spawn(function() -- Line: 89; upvalues: a2 (upval), u75 (val)
                a2.onProceed(u75)
            end)
        end
    end

    if a2.onPhaseChanged then
        a2.onPhaseChanged("Checking")
    end

    local u15 = false
    local u19 = GetModerationDetail({abuseVector = a1})
    u4 = task.delay(
        a2.timeoutSeconds or u31 / 1000,
        function() -- Line: 200; upvalues: u4 (ref), u15 (ref), u19 (val), u3 (ref), a2 (val), u2 (ref)
            u4 = nil

            if u15 then
                return
            end

            u15 = true
            u19:cancel()

            if not u3 then
                u3 = true

                if a2.onPhaseChanged then
                    a2.onPhaseChanged("Settled")
                end
            end

            if u2 then
                return
            end

            u2 = true
            local spawn = task.spawn
            local u18 = "CheckFailed"

            spawn(function() -- Line: 89; upvalues: a2 (upval), u18 (val)
                a2.onProceed(u18)
            end)
        end
    )

    local function finishCheck() -- Line: 210; upvalues: u15 (ref), u4 (ref)
        if u15 then
            return false
        end

        u15 = true

        if u4 then
            task.cancel(u4)

            u4 = nil
        end

        return true
    end

    u19:andThen(
        function(a1) -- Line: 223; upvalues: u15 (ref), u4 (ref), u3 (ref), a2 (val), u2 (ref), showDialog (val)
            local spawn_2, u51, v1

            if not u15 then
                u15 = true

                if u4 then
                    task.cancel(u4)

                    u4 = nil
                end

                v1 = true
            else
                v1 = false
            end

            if not v1 then
                return
            end

            if a1 == nil then
                if not u3 then
                    u3 = true

                    if a2.onPhaseChanged then
                        a2.onPhaseChanged("Settled")
                    end
                end

                if u2 then
                    return
                end

                u2 = true
                spawn_2 = task.spawn
                u51 = "Clear"

                spawn_2(function() -- Line: 89; upvalues: a2 (upval), u51 (val)
                    a2.onProceed(u51)
                end)

                return
            end

            if type(a1) == "table" and next(a1) == nil then
                if not u3 then
                    u3 = true

                    if a2.onPhaseChanged then
                        a2.onPhaseChanged("Settled")
                    end
                end

                if u2 then
                    return
                end

                u2 = true
                spawn_2 = task.spawn
                u51 = "Clear"

                spawn_2(function() -- Line: 89; upvalues: a2 (upval), u51 (val)
                    a2.onProceed(u51)
                end)

                return
            end

            if type(a1) == "table" then
                showDialog(a1)
                return
            end

            if not u3 then
                u3 = true

                if a2.onPhaseChanged then
                    a2.onPhaseChanged("Settled")
                end
            end

            if u2 then
                return
            end

            u2 = true
            local spawn = task.spawn
            local u34 = "CheckFailed"

            spawn(function() -- Line: 89; upvalues: a2 (upval), u34 (val)
                a2.onProceed(u34)
            end)
        end,
        function() -- Line: 235; upvalues: u15 (ref), u4 (ref), u3 (ref), a2 (val), u2 (ref)
            local v1

            if not u15 then
                u15 = true

                if u4 then
                    task.cancel(u4)

                    u4 = nil
                end

                v1 = true
            else
                v1 = false
            end

            if v1 then
                if not u3 then
                    u3 = true

                    if a2.onPhaseChanged then
                        a2.onPhaseChanged("Settled")
                    end
                end

                if u2 then
                    return
                end

                u2 = true
                local spawn = task.spawn
                local u21 = "CheckFailed"

                spawn(function() -- Line: 89; upvalues: a2 (upval), u21 (val)
                    a2.onProceed(u21)
                end)
            end
        end
    )
end