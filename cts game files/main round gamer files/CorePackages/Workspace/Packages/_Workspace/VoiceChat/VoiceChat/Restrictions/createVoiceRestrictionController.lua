-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Restrictions.createVoiceRestrictionController
-- Decompile time: 56.95 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local Parent = VoiceChat.Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local FIntVoiceRestrictionExpiryGraceSeconds = require(VoiceChat.Flags.FIntVoiceRestrictionExpiryGraceSeconds)
local u16 = {UNACKNOWLEDGED_UNEXPIRED = 8, ACKNOWLEDGED_UNEXPIRED = 9, UNACKNOWLEDGED_EXPIRED = 10}

local function isUFRBanReason(a1) -- Line: 62; types: a1: number?
    local v1 = true

    if a1 ~= 8 then
        v1 = true

        if a1 ~= 9 then
            v1 = a1 == 10
        end
    end

    return v1
end

local function isUnacknowledgedBanReason(a1) -- Line: 68; types: a1: number?
    local v1 = true

    if a1 ~= 8 then
        v1 = a1 == 10
    end

    return v1
end

local function isJoinLikeTrigger(a1) -- Line: 73; types: a1: string
    local v1 = true

    if a1 ~= "gameJoin" then
        v1 = true

        if a1 ~= "expiry" then
            v1 = a1 == "acknowledgement"
        end
    end

    return v1
end

return function(a1)
    -- Line: 82
    -- upvalues: Signals (val), FIntVoiceRestrictionExpiryGraceSeconds (val), u16 (val), Promise (val)
    -- types: a1: table
    local normal, normal_2 = Signals.createSignal("normal")
    local getNow = a1.getNow
    local u7 = false
    local u8 = nil
    local u9 = nil
    local u10 = false
    local u11 = false
    local check = nil

    local function hasEnded(a1) -- Line: 98; upvalues: getNow (val); types: a1: table
        local bannedUntil = a1.bannedUntil
        local v1 = false

        if bannedUntil ~= nil then
            v1 = bannedUntil.Seconds <= getNow()
        end

        return v1
    end

    local function cancelExpiry() -- Line: 103; upvalues: u11 (ref), u9 (ref)
        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end
    end

    local function endRestriction() -- Line: 111; upvalues: u11 (ref), u9 (ref), u10 (ref), normal_2 (val)
        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        u10 = false
        normal_2("hiddenUntilRejoin")
    end

    local function scheduleExpiryCheck(a1)
        -- Line: 118
        -- upvalues: u11 (ref), u9 (ref), getNow (val), check (ref)
        -- types: a1: number
        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        u9 = task.delay(
            math.max(a1 - getNow(), 0),
            function() -- Line: 121; upvalues: u9 (upval), u11 (upval), check (upval)
                u9 = nil
                u11 = false

                check("expiry")
            end
        )
    end

    local function scheduleExpiryAfterEnd(a1)
        -- Line: 129
        -- upvalues: FIntVoiceRestrictionExpiryGraceSeconds (upval), u11 (ref), u9 (ref), getNow (val), check (ref)
        -- types: a1: number?
        if not a1 then
            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            return
        end

        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        u9 = task.delay(
            math.max(a1 + FIntVoiceRestrictionExpiryGraceSeconds - getNow(), 0),
            function() -- Line: 121; upvalues: u9 (upval), u11 (upval), check (upval)
                u9 = nil
                u11 = false

                check("expiry")
            end
        )
    end

    local function createAcknowledgementHandler(a1)
        -- Line: 142
        -- upvalues: normal (val), u10 (ref), getNow (val), check (ref)
        -- types: a1: table
        return function() -- Line: 143; upvalues: normal (upval), u10 (upval), a1 (val), getNow (upval), check (upval)
            if normal(false) == "restricted" and not u10 then
                local bannedUntil = a1.bannedUntil

                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                    check("acknowledgement")
                end
            end
        end
    end

    local function showUFRRestriction(a1_2, a2)
        -- Line: 154
        -- upvalues: a1 (val), normal (val), u10 (ref), getNow (val), check (ref)
        -- types: a1_2: table, a2: string
        a1.showUFRRestriction(
            a1_2,
            a2,
            function() -- Line: 143; upvalues: normal (upval), u10 (upval), a1_2 (val), getNow (upval), check (upval)
                if normal(false) == "restricted" and not u10 then
                    local bannedUntil = a1_2.bannedUntil

                    if not bannedUntil or bannedUntil.Seconds <= getNow() then
                        check("acknowledgement")
                    end
                end
            end
        )
    end

    local function failCheck(a1_2, a2)
        -- Line: 159
        -- upvalues: u11 (ref), u9 (ref), u10 (ref), normal_2 (val), a1 (val)
        -- types: a1_2: string, a2: string
        if a1_2 ~= "expiry" and a1_2 ~= "acknowledgement" then
            a1.onError(a2)
            return
        end

        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        u10 = false
        normal_2("hiddenUntilRejoin")
    end

    local function showDialogIfUnseen(a1_2, a2, a3)
        -- Line: 172
        -- upvalues: u16 (upval), a1 (val), normal (val), u10 (ref), getNow (val), check (ref)
        -- types: a1_2: table, a2: table, a3: function
        local v1, v2
        local trigger = a1_2.trigger
        local banReason = a2.banReason
        local v3 = true

        if banReason ~= u16.UNACKNOWLEDGED_UNEXPIRED then
            v3 = true

            if banReason ~= u16.ACKNOWLEDGED_UNEXPIRED then
                v3 = banReason == u16.UNACKNOWLEDGED_EXPIRED
            end
        end

        if v3 and trigger == "removedFromVoice" then
            if false then
                if v3 then
                    a1.showUFRRestriction(
                        a2,
                        trigger,
                        function()
                            -- Line: 143
                            -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                            if normal(false) == "restricted" and not u10 then
                                local bannedUntil = a2.bannedUntil

                                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                    check("acknowledgement")
                                end
                            end
                        end
                    )
                    return
                end

                a1.showLegacyRestriction(a2, v2, a3)

                return
            end

            if not a1_2.micTapped then
                if v1 == nil then
                    a1.onError("InformedOfBanUnavailable")
                    return
                end

                return
            end

            if v3 then
                a1.showUFRRestriction(
                    a2,
                    "micTap",
                    function()
                        -- Line: 143
                        -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                        if normal(false) == "restricted" and not u10 then
                            local bannedUntil = a2.bannedUntil

                            if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                check("acknowledgement")
                            end
                        end
                    end
                )
                return
            end

            a1.showLegacyRestriction(a2, v2, a3)

            return
        end

        v2 = true

        if trigger ~= "gameJoin" then
            v2 = true

            if trigger ~= "expiry" then
                v2 = trigger == "acknowledgement"
            end
        end

        if not v2 then
            if true then
                if v3 then
                    a1.showUFRRestriction(
                        a2,
                        trigger,
                        function()
                            -- Line: 143
                            -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                            if normal(false) == "restricted" and not u10 then
                                local bannedUntil = a2.bannedUntil

                                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                    check("acknowledgement")
                                end
                            end
                        end
                    )
                    return
                end

                a1.showLegacyRestriction(a2, v2, a3)

                return
            end

            if not a1_2.micTapped then
                if v1 == nil then
                    a1.onError("InformedOfBanUnavailable")
                    return
                end

                return
            end

            if v3 then
                a1.showUFRRestriction(
                    a2,
                    "micTap",
                    function()
                        -- Line: 143
                        -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                        if normal(false) == "restricted" and not u10 then
                            local bannedUntil = a2.bannedUntil

                            if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                check("acknowledgement")
                            end
                        end
                    end
                )
                return
            end

            a1.showLegacyRestriction(a2, v2, a3)

            return
        end

        if v3 then
            if a2.banReason == 9 == false then
                if v3 then
                    a1.showUFRRestriction(
                        a2,
                        trigger,
                        function()
                            -- Line: 143
                            -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                            if normal(false) == "restricted" and not u10 then
                                local bannedUntil = a2.bannedUntil

                                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                    check("acknowledgement")
                                end
                            end
                        end
                    )
                    return
                end

                a1.showLegacyRestriction(a2, v2, a3)

                return
            end

            if not a1_2.micTapped then
                if v1 == nil then
                    a1.onError("InformedOfBanUnavailable")
                    return
                end

                return
            end

            if v3 then
                a1.showUFRRestriction(
                    a2,
                    "micTap",
                    function()
                        -- Line: 143
                        -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                        if normal(false) == "restricted" and not u10 then
                            local bannedUntil = a2.bannedUntil

                            if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                check("acknowledgement")
                            end
                        end
                    end
                )
                return
            end

            a1.showLegacyRestriction(a2, v2, a3)

            return
        end

        v1 = a1.getInformedOfBan()

        if not a3() then
            return
        end

        if v1 == false then
            if v3 then
                a1.showUFRRestriction(
                    a2,
                    trigger,
                    function()
                        -- Line: 143
                        -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                        if normal(false) == "restricted" and not u10 then
                            local bannedUntil = a2.bannedUntil

                            if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                check("acknowledgement")
                            end
                        end
                    end
                )
                return
            end

            a1.showLegacyRestriction(a2, v2, a3)

            return
        end

        if not a1_2.micTapped then
            if v1 == nil then
                a1.onError("InformedOfBanUnavailable")
                return
            end

            return
        end

        if v3 then
            a1.showUFRRestriction(
                a2,
                "micTap",
                function()
                    -- Line: 143
                    -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                    if normal(false) == "restricted" and not u10 then
                        local bannedUntil = a2.bannedUntil

                        if not bannedUntil or bannedUntil.Seconds <= getNow() then
                            check("acknowledgement")
                        end
                    end
                end
            )
            return
        end

        a1.showLegacyRestriction(a2, v2, a3)
    end

    local function handleEndedRestriction(a1_2, a2)
        -- Line: 218
        -- upvalues: u16 (upval), getNow (val), FIntVoiceRestrictionExpiryGraceSeconds (upval), u11 (ref), u9 (ref)
        -- upvalues: check (ref), a1 (val), normal (val), u10 (ref), normal_2 (val)
        -- types: a1_2: table, a2: table
        local trigger = a1_2.trigger
        local banReason = a2.banReason
        local v1 = true

        if banReason ~= u16.UNACKNOWLEDGED_UNEXPIRED then
            v1 = true

            if banReason ~= u16.ACKNOWLEDGED_UNEXPIRED then
                v1 = banReason == u16.UNACKNOWLEDGED_EXPIRED
            end
        end

        if trigger == "removedFromVoice" then
            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            u9 = task.delay(
                math.max(getNow() + FIntVoiceRestrictionExpiryGraceSeconds - getNow(), 0),
                function() -- Line: 121; upvalues: u9 (upval), u11 (upval), check (upval)
                    u9 = nil
                    u11 = false

                    check("expiry")
                end
            )
            u11 = true
        end

        if u11 then
            if v1 then
                if trigger == "micTap" or a1_2.micTapped then
                    a1.showUFRRestriction(
                        a2,
                        "micTap",
                        function()
                            -- Line: 143
                            -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                            if normal(false) == "restricted" and not u10 then
                                local bannedUntil = a2.bannedUntil

                                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                    check("acknowledgement")
                                end
                            end
                        end
                    )
                end
            end

            return
        end

        u11 = false

        if u9 then
            task.cancel(u9)

            u9 = nil
        end

        u10 = false
        normal_2("hiddenUntilRejoin")

        local banReason_2 = a2.banReason
        local v2 = true

        if banReason_2 ~= u16.UNACKNOWLEDGED_UNEXPIRED then
            v2 = banReason_2 == u16.UNACKNOWLEDGED_EXPIRED
        end

        if v2 and trigger ~= "acknowledgement" then
            a1.showUFRRestriction(
                a2,
                trigger,
                function()
                    -- Line: 143
                    -- upvalues: normal (upval), u10 (upval), a2 (val), getNow (upval), check (upval)
                    if normal(false) == "restricted" and not u10 then
                        local bannedUntil = a2.bannedUntil

                        if not bannedUntil or bannedUntil.Seconds <= getNow() then
                            check("acknowledgement")
                        end
                    end
                end
            )
        end
    end

    local function runCheck(a1_2, a2)
        -- Line: 243
        -- upvalues: u8 (ref), a1 (val), u11 (ref), u9 (ref), u10 (ref), normal_2 (val), getNow (val)
        -- upvalues: FIntVoiceRestrictionExpiryGraceSeconds (upval), check (ref), showDialogIfUnseen (val), normal (val)
        -- upvalues: handleEndedRestriction (val)
        -- types: a1_2: table, a2: table?
        local function isCurrent() -- Line: 244; upvalues: u8 (upval), a1_2 (val)
            return u8 == a1_2
        end

        local trigger = a1_2.trigger
        local u7 = a2

        if not u7 then
            u7 = a1.getSettings()
        end

        if not (u8 == a1_2) then
            return
        end

        if not u7 then
            if trigger ~= "expiry" and trigger ~= "acknowledgement" then
                a1.onError("SettingsUnavailable")
                return
            end

            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            u10 = false
            normal_2("hiddenUntilRejoin")

            return
        end

        if u7.isBanned then
            local bannedUntil = u7.bannedUntil
            local v1 = false

            if bannedUntil ~= nil then
                v1 = bannedUntil.Seconds <= getNow()
            end

            if not v1 then
                u10 = false
                normal_2("restricted")

                local Seconds = if not u7.bannedUntil then nil else u7.bannedUntil.Seconds

                if not Seconds then
                    u11 = false

                    if u9 then
                        task.cancel(u9)

                        u9 = nil
                    end
                else
                    u11 = false

                    if u9 then
                        task.cancel(u9)

                        u9 = nil
                    end

                    u9 = task.delay(
                        math.max(Seconds + FIntVoiceRestrictionExpiryGraceSeconds - getNow(), 0),
                        function() -- Line: 121; upvalues: u9 (upval), u11 (upval), check (upval)
                            u9 = nil
                            u11 = false

                            check("expiry")
                        end
                    )
                end

                showDialogIfUnseen(a1_2, u7, isCurrent)

                return
            end
        end

        if u10 then
            if trigger == "micTap" or a1_2.micTapped then
                a1.showUFRRestriction(
                    u7,
                    "micTap",
                    function()
                        -- Line: 143
                        -- upvalues: normal (upval), u10 (upval), u7 (val), getNow (upval), check (upval)
                        if normal(false) == "restricted" and not u10 then
                            local bannedUntil = u7.bannedUntil

                            if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                check("acknowledgement")
                            end
                        end
                    end
                )
            end

            return
        end

        if not u7.isBanned and u7.banReason ~= 10 then
            if trigger ~= "gameJoin" and trigger ~= "removedFromVoice" then
                u11 = false

                if u9 then
                    task.cancel(u9)

                    u9 = nil
                end

                u10 = false
                normal_2("hiddenUntilRejoin")

                return
            end

            a1.onError("PlayerModeratedBadState")

            return
        end

        handleEndedRestriction(a1_2, u7)
    end

    function check(a1_2, a2)
        -- Line: 279
        -- upvalues: u7 (ref), Promise (upval), u8 (ref), u10 (ref), u11 (ref), u9 (ref), getNow (val), normal_2 (val)
        -- upvalues: runCheck (val), a1 (val)
        -- types: a1_2: string, a2: table?
        if u7 then
            return Promise.resolve()
        end

        local v1 = u8

        if a1_2 == "micTap" and v1 and v1.promise then
            v1.micTapped = true
            return v1.promise
        end

        if a1_2 == "gameJoin" or a1_2 == "removedFromVoice" and not u10 then
            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end
        end

        if a1_2 == "gameJoin" or a1_2 == "expiry" then
            u10 = false
        end

        local u21 = {micTapped = false, trigger = a1_2}
        u8 = u21
        local u31 = if not a2 then nil else if a2.banReason == nil then nil else a2
        local isBanned = false

        if a1_2 == "gameJoin" then
            isBanned = false

            if u31 ~= nil then
                isBanned = u31.isBanned

                if isBanned then
                    local bannedUntil = u31.bannedUntil
                    isBanned = false

                    if bannedUntil ~= nil then
                        isBanned = bannedUntil.Seconds <= getNow()
                    end
                end
            end
        end

        if a1_2 ~= "micTap" and not isBanned then
            normal_2("restricted")
        end

        local v2 = (Promise.defer(function(a1) -- Line: 315; upvalues: runCheck (upval), u21 (val), u31 (val)
            runCheck(u21, u31)
            a1()
        end)):catch(function()
            -- Line: 318
            -- upvalues: u8 (upval), u21 (val), a1_2 (val), u11 (upval), u9 (upval), u10 (upval), normal_2 (upval)
            -- upvalues: a1 (upval)
            if u8 ~= u21 then
                return
            end

            if a1_2 ~= "expiry" and a1_2 ~= "acknowledgement" then
                a1.onError("RestrictionRequestFailed")
                return
            end

            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            u10 = false
            normal_2("hiddenUntilRejoin")
        end)
        u21.promise = v2

        v2:finally(function() -- Line: 324; upvalues: u21 (val)
            u21.promise = nil
        end)

        return v2
    end

    return {
        getPresentationState = normal,
        check = check,
        applyUFRTimeout = function(a1)
            -- Line: 335
            -- upvalues: u7 (ref), u8 (ref), u10 (ref), normal_2 (val), FIntVoiceRestrictionExpiryGraceSeconds (upval)
            -- upvalues: u11 (ref), u9 (ref), getNow (val), check (ref)
            -- types: a1: number?
            if u7 then
                return
            end

            u8 = nil
            u10 = true

            normal_2("restricted")

            if not a1 then
                u11 = false

                if u9 then
                    task.cancel(u9)

                    u9 = nil
                end

                return
            end

            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            u9 = task.delay(
                math.max(a1 + FIntVoiceRestrictionExpiryGraceSeconds - getNow(), 0),
                function() -- Line: 121; upvalues: u9 (upval), u11 (upval), check (upval)
                    u9 = nil
                    u11 = false

                    check("expiry")
                end
            )
        end,
        showPendingAcknowledgement = function(a1_2)
            -- Line: 350
            -- upvalues: u7 (ref), normal (val), u8 (ref), u10 (ref), a1 (val), getNow (val), check (ref)
            -- types: a1_2: table
            if not u7 and not a1_2.isBanned and a1_2.banReason == 10 then
                if normal(false) == "normal" and not u8 and not u10 then
                    a1.showUFRRestriction(
                        a1_2,
                        "gameJoin",
                        function()
                            -- Line: 143
                            -- upvalues: normal (upval), u10 (upval), a1_2 (val), getNow (upval), check (upval)
                            if normal(false) == "restricted" and not u10 then
                                local bannedUntil = a1_2.bannedUntil

                                if not bannedUntil or bannedUntil.Seconds <= getNow() then
                                    check("acknowledgement")
                                end
                            end
                        end
                    )
                end
            end
        end,
        dispose = function() -- Line: 362; upvalues: u7 (ref), u8 (ref), u11 (ref), u9 (ref), normal_2 (val)
            u7 = true

            if u8 and u8.promise then
                u8.promise:cancel()
            end

            u8 = nil
            u11 = false

            if u9 then
                task.cancel(u9)

                u9 = nil
            end

            normal_2("normal")
        end,
    }
end