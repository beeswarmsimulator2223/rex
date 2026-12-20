-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useCountdownBinding
-- Decompile time: 6.86 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local Localization = (require(Parent.RobloxAppLocales)).Localization
local React = require(Parent.React)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local u30 = if not FFlagAppChatReactiveFeatureRestrictions then
    nil
else
    Localization.new(LocalizationService.RobloxLocaleId)

return function(a1, a2)
    -- Line: 24
    -- upvalues: React (val), FFlagAppChatReactiveFeatureRestrictions (val), u30 (val), LocalizationService (val)
    -- upvalues: RunService (val)
    -- types: a1: number?, a2: string?
    local v1, u6 = React.useBinding(a2 or "")
    local v2 = {a2, a1}
    local u13 = React.useCallback(
        function()
            -- Line: 26
            -- upvalues: a1 (val), FFlagAppChatReactiveFeatureRestrictions (upval), u30 (upval)
            -- upvalues: LocalizationService (upval), u6 (val), a2 (val)
            local RobloxLocaleId, v1, v2

            if a1 == nil then
                u6(a2 or "")
                return 0
            end

            local v3 = math.max(a1 - DateTime.now().UnixTimestamp, 0)

            if not FFlagAppChatReactiveFeatureRestrictions or u30 == nil then
                if not (v3 >= 3600) then
                    v1 = (DateTime.fromUnixTimestamp(v3)):FormatUniversalTime("m:ss", LocalizationService.RobloxLocaleId)
                else
                    v2 = DateTime.fromUnixTimestamp(v3)
                    RobloxLocaleId = LocalizationService.RobloxLocaleId
                    v1 = v2:FormatUniversalTime(if not FFlagAppChatReactiveFeatureRestrictions then "h:mm:ss" else "HH:mm:ss", RobloxLocaleId)
                end
            elseif v3 >= 86400 then
                v2 = math.ceil(v3 / 86400)
                v1 = if v2 ~= 1 then
                    u30:Format(
                        "Feature.InExperienceIntervention.Label.TimeLeft.Day.Plural",
                        {number = v2}
                    )
                else
                    u30:Format("Feature.InExperienceIntervention.Label.TimeLeft.Day.Singular")
            elseif not (v3 >= 3600) then
                v1 = (DateTime.fromUnixTimestamp(v3)):FormatUniversalTime("m:ss", LocalizationService.RobloxLocaleId)
            else
                v2 = DateTime.fromUnixTimestamp(v3)
                RobloxLocaleId = LocalizationService.RobloxLocaleId
                v1 = v2:FormatUniversalTime(if not FFlagAppChatReactiveFeatureRestrictions then "h:mm:ss" else "HH:mm:ss", RobloxLocaleId)
            end

            u6(v1)

            return v3
        end,
        v2
    )
    local v3 = {u13}

    React.useEffect(
        function() -- Line: 63; upvalues: u13 (val)
            u13()
        end,
        v3
    )

    v3 = {a1, u13}
    React.useEffect(
        function() -- Line: 68; upvalues: a1 (val), RunService (upval), u13 (val)
            local u15 = nil

            if a1 ~= nil then
                local u6 = a1 - DateTime.now().UnixTimestamp

                if u6 > 0 then
                    local u8 = 0
                    u15 = RunService.Heartbeat:Connect(function()
                        -- Line: 77
                        -- upvalues: u8 (ref), u6 (ref), u13 (upval), u15 (ref)
                        local v1 = os.clock()

                        if v1 - u8 < 1 then
                            return
                        end

                        u8 = v1
                        u6 = u13()

                        if u6 <= 0 and u15 then
                            u15:Disconnect()

                            u15 = nil
                        end
                    end)
                end
            end

            return function() -- Line: 91; upvalues: u15 (ref)
                if u15 ~= nil then
                    u15:Disconnect()

                    u15 = nil
                end
            end
        end,
        v3
    )

    return v1
end