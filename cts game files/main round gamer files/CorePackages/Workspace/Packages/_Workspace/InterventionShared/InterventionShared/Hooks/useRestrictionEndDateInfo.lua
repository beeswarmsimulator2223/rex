-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useRestrictionEndDateInfo
-- Decompile time: 3.50 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local useEffect = React.useEffect
local useMemo = React.useMemo
local useState = React.useState
local dependencyArray = require(Parent.RoactUtils).Hooks.dependencyArray
local u33 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)

local function formatCountdown(a1) -- Line: 37; upvalues: u33 (val), LocalizationService (val); types: a1: number
    if a1 <= 0 then
        return nil
    end

    local v1 = math.ceil(a1 / 60) * 60

    if not (v1 >= 86400) then
        return u33:Format(
            "Feature.InExperienceIntervention.Label.TimeLeft.Hours",
            {
                time = (DateTime.fromUnixTimestamp(v1)):FormatUniversalTime("HH:mm", LocalizationService.RobloxLocaleId),
            }
        )
    end

    local v2 = math.ceil(v1 / 86400)

    if v2 == 1 then
        return (u33:Format("Feature.InExperienceIntervention.Label.TimeLeft.Day.Singular"))
    end

    return (u33:Format(
        "Feature.InExperienceIntervention.Label.TimeLeft.Day.Plural",
        {number = v2}
    ))
end

return function(a1)
    -- Line: 70
    -- upvalues: useMemo (val), LocalizationService (val), dependencyArray (val), useState (val), formatCountdown (val)
    -- upvalues: useEffect (val), RunService (val)
    -- types: a1: string?
    local u4 = if not a1 then nil else if a1 == "" then nil else DateTime.fromIsoDate(a1)
    local v1 = useMemo(
        function() -- Line: 73; upvalues: u4 (val), LocalizationService (upval)
            if u4 then
                return (u4:FormatLocalTime("LLL", LocalizationService.RobloxLocaleId))
            end

            return nil
        end,
        dependencyArray(u4)
    )
    local v2, u15 = useState(function() -- Line: 77; upvalues: u4 (val), formatCountdown (upval)
        if u4 == nil then
            return nil
        end

        return formatCountdown((math.max(u4.UnixTimestamp - DateTime.now().UnixTimestamp, 0)))
    end)

    useEffect(
        function() -- Line: 86; upvalues: u4 (val), u15 (val), formatCountdown (upval), RunService (upval)
            if u4 == nil then
                u15(nil)
                return
            end

            local v1 = DateTime.now()
            local v2 = u4.UnixTimestamp - v1.UnixTimestamp

            if v2 <= 0 then
                u15(nil)
                return
            end

            u15(formatCountdown(v2))

            local u19 = 0
            local u20 = nil
            u20 = RunService.Heartbeat:Connect(function()
                -- Line: 107
                -- upvalues: u19 (ref), u4 (upval), u15 (upval), formatCountdown (upval), u20 (ref)
                local v1 = os.clock()

                if v1 - u19 < 1 then
                    return
                end

                u19 = v1
                local v2 = math.max(u4.UnixTimestamp - DateTime.now().UnixTimestamp, 0)

                u15(formatCountdown(v2))

                if v2 <= 0 and u20 then
                    u20:Disconnect()

                    u20 = nil
                end
            end)

            return function() -- Line: 125; upvalues: u20 (ref)
                if u20 then
                    u20:Disconnect()

                    u20 = nil
                end
            end
        end,
        dependencyArray(u4, u15)
    )

    return {formattedEndDate = v1, countdownText = v2}
end