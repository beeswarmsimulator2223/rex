-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Restrictions.createVoiceRestrictionController_DEPRECATED
-- Decompile time: 10.86 ms

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)

return function(a1) -- Line: 35; upvalues: Signals (val), Promise (val); types: a1: table
    local normal_2, normal = Signals.createSignal("normal")
    local u6 = 0
    local u7 = false
    local u8 = nil
    local u9 = nil
    local u10 = false
    local u11 = nil

    local function cancelExpiry() -- Line: 46; upvalues: u11 (ref)
        if u11 then
            task.cancel(u11)

            u11 = nil
        end
    end

    local function expireRestriction() -- Line: 54; upvalues: u7 (ref), u11 (ref), u6 (ref), normal (val)
        if u7 then
            return
        end

        if u11 then
            task.cancel(u11)

            u11 = nil
        end

        u6 = u6 + 1
        normal("hiddenUntilRejoin")
    end

    local function scheduleExpiry(a1)
        -- Line: 65
        -- upvalues: u11 (ref), u7 (ref), u6 (ref), normal (val)
        -- types: a1: table
        if u11 then
            task.cancel(u11)

            u11 = nil
        end

        local bannedUntil = a1.bannedUntil

        if not bannedUntil then
            return
        end

        local v1 = bannedUntil.Seconds - DateTime.now().UnixTimestamp

        if v1 <= 0 then
            return
        end

        u11 = task.delay(
            v1,
            function() -- Line: 78; upvalues: u11 (upval), u7 (upval), u6 (upval), normal (upval)
                u11 = nil

                if u7 then
                    return
                end

                if u11 then
                    task.cancel(u11)

                    u11 = nil
                end

                u6 = u6 + 1
                normal("hiddenUntilRejoin")
            end
        )
    end

    local function runCheck(a1_2, a2, a3)
        -- Line: 85
        -- upvalues: a1 (val), u11 (ref), normal (val), scheduleExpiry (val), u10 (ref)
        -- types: a1_2: string, a2: table?, a3: function
        local v1 = a2

        if not v1 or v1.banReason == nil then
            v1 = a1.getSettings()
        end

        if not a3() then
            return
        end

        if not v1 then
            a1.onError("SettingsUnavailable")
            return
        end

        if not v1.isBanned then
            if a1_2 ~= "micTap" then
                a1.onError("PlayerModeratedBadState")
                return
            end

            if u11 then
                task.cancel(u11)

                u11 = nil
            end

            normal("hiddenUntilRejoin")

            return
        end

        normal("restricted")
        scheduleExpiry(v1)

        local v2 = if a1_2 ~= "gameJoin" then false else a1.getInformedOfBan()

        if not a3() then
            return
        end

        if v2 == false then
            a1.showLegacyRestriction(v1, a1_2, a3)
            return
        end

        if u10 then
            a1.showLegacyRestriction(v1, "micTap", a3)
            return
        end

        if v2 == nil then
            a1.onError("InformedOfBanUnavailable")
        end
    end

    return {
        getPresentationState = normal_2,
        check = function(a1_2, a2)
            -- Line: 130
            -- upvalues: u7 (ref), Promise (upval), u11 (ref), u6 (ref), normal (val), u8 (ref), u9 (ref), u10 (ref)
            -- upvalues: runCheck (val), a1 (val)
            -- types: a1_2: string, a2: table?
            if u7 then
                return Promise.resolve()
            end

            if a1_2 == "expiry" then
                if not u7 then
                    if u11 then
                        task.cancel(u11)

                        u11 = nil
                    end

                    u6 = u6 + 1
                    normal("hiddenUntilRejoin")
                end

                return Promise.resolve()
            end

            if a1_2 == "micTap" and u8 then
                if u9 == "gameJoin" then
                    u10 = true
                end

                return u8
            end

            if a1_2 == "gameJoin" then
                if u11 then
                    task.cancel(u11)

                    u11 = nil
                end
            elseif a1_2 == "removedFromVoice" and u11 then
                task.cancel(u11)

                u11 = nil
            end

            u10 = false
            u6 = u6 + 1
            local u33 = u6

            local function isCurrent() -- Line: 155; upvalues: u7 (upval), u6 (upval), u33 (val)
                return not u7 and u6 == u33
            end

            if a1_2 ~= "micTap" then
                normal("restricted")
            end

            local u54 = (Promise.defer(function(a1)
                -- Line: 166
                -- upvalues: runCheck (upval), a1_2 (val), a2 (val), isCurrent (val)
                runCheck(a1_2, a2, isCurrent)
                a1()
            end)):catch(function() -- Line: 169; upvalues: u7 (upval), u6 (upval), u33 (val), a1 (upval)
                if not u7 and u6 == u33 then
                    a1.onError("RestrictionRequestFailed")
                end
            end)
            u8 = u54
            u9 = a1_2

            u54:finally(function() -- Line: 177; upvalues: u8 (upval), u54 (val), u9 (upval), u10 (upval)
                if u8 == u54 then
                    u8 = nil
                    u9 = nil
                    u10 = false
                end
            end)

            return u54
        end,
        dispose = function() -- Line: 190; upvalues: u7 (ref), u6 (ref), u8 (ref), u9 (ref), u10 (ref), u11 (ref), normal (val)
            u7 = true
            u6 = u6 + 1

            if u8 then
                u8:cancel()

                u8 = nil
                u9 = nil
                u10 = false
            end

            if u11 then
                task.cancel(u11)

                u11 = nil
            end

            normal("normal")
        end,
    }
end