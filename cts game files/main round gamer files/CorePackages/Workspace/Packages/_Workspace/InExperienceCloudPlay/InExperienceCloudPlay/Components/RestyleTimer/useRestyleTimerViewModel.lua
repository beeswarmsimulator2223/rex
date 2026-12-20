-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.Components.RestyleTimer.useRestyleTimerViewModel
-- Decompile time: 10.66 ms

local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local React = require(Parent.React)

require(InExperienceCloudPlay.CloudPlayTelemetry)

local RestyleSessionTelemetry = require(script.Parent.RestyleSessionTelemetry)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.RestyleTimerView)

local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local useSecondsLeft = require(InExperienceCloudPlay.Hooks.useSecondsLeft)
local useServiceProperty = require(InExperienceCloudPlay.Hooks.useServiceProperty)
local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)
local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local function formatTimeLeft(a1) -- Line: 29; types: a1: number
    return string.format("%02d:%02d", a1 // 60, a1 % 60)
end

return function(a1)
    -- Line: 33
    -- upvalues: React (val), getCloudClientService (val), useServiceProperty (val), useSecondsLeft (val)
    -- upvalues: FFlagLuaAppCloudClientRobloxRealityNameParam (val), useLocalization (val)
    -- upvalues: FStringLuaAppCloudClientRobloxRealityName (val), RestyleSessionTelemetry (val)
    -- types: a1: table
    local v1
    local u5 = React.useMemo(
        getCloudClientService,
        {}
    )
    local u9 = useServiceProperty(u5, "IsRobloxRealityEnvironment")
    local u13 = useServiceProperty(u5, "RobloxRealityFilterEnabled")
    local v2 = useServiceProperty(u5, "SessionTimeLimit")
    local u20 = false

    if u9 == true then
        u20 = not a1.isHidden
    end

    local u38 = useSecondsLeft(if not u20 then nil else u5, if typeof(v2) ~= "number" then nil else v2)
    local u42, u43 = React.useState(false)
    local u47 = React.useRef(nil)

    if not FFlagLuaAppCloudClientRobloxRealityNameParam then
        v1 = useLocalization(
            if not u20 then
                {}
            else
                {
                    restyle = "Feature.CloudClient.Label.RobloxReality",
                    timeLeft = "Feature.CloudClient.Label.TimeLeft",
                    description = "Feature.CloudClient.Description.RobloxRealityPreview",
                }
        )
    else
        v1 = useLocalization(
            if not u20 then
                {}
            else
                {
                    timeLeft = "Feature.CloudClient.Label.TimeLeft",
                    description = {
                        "Feature.CloudClient.Description.RobloxRealityPreviewV2",
                        productName = FStringLuaAppCloudClientRobloxRealityName,
                    },
                }
        )
    end

    local v3 = React.useCallback(
        function() -- Line: 65; upvalues: u47 (val), u43 (val)
            u47.current = "chip"
            u43(function(a1) -- Line: 67
                return not a1
            end)
        end,
        {}
    )
    local v4 = React.useCallback(
        function() -- Line: 71; upvalues: u47 (val), u43 (val)
            u47.current = "outside"
            u43(false)
        end,
        {}
    )
    local v5 = {u5}
    local v6 = React.useCallback(
        function(a1) -- Line: 75; upvalues: u5 (val), RestyleSessionTelemetry (upval); types: a1: boolean
            if u5 then
                u5.RobloxRealityFilterEnabled = a1
            end

            RestyleSessionTelemetry.toggled(a1)
        end,
        v5
    )
    local onAreaChanged = a1.onAreaChanged
    local v7 = {onAreaChanged}
    v5 = React.useCallback(
        function(a1) -- Line: 82; upvalues: onAreaChanged (val); types: a1: userdata
            if onAreaChanged then
                onAreaChanged("restyle-timer", a1.AbsolutePosition, a1.AbsoluteSize)
            end
        end,
        v7
    )
    local u109 = React.useRef(a1.onAreaRemoved)
    u109.current = a1.onAreaRemoved
    local v8 = {u20}

    React.useEffect(
        function() -- Line: 91; upvalues: u20 (val), u47 (val), u43 (val), u109 (val)
            if u20 then
                return function() -- Line: 97; upvalues: u109 (upval)
                    local current = u109.current

                    if current then
                        current("restyle-timer")
                    end
                end
            end

            u47.current = "hidden"
            u43(false)

            return nil
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 105; upvalues: RestyleSessionTelemetry (upval)
            return RestyleSessionTelemetry.mount()
        end,
        {}
    )

    local useEffect_3 = React.useEffect
    v8 = {u20, a1.isTopBarVisible}

    useEffect_3(
        function() -- Line: 108; upvalues: u20 (val), a1 (val), RestyleSessionTelemetry (upval)
            if u20 and a1.isTopBarVisible ~= false then
                RestyleSessionTelemetry.chipShown()
            end
        end,
        v8
    )

    v8 = {u9, u13}
    React.useEffect(
        function() -- Line: 113; upvalues: u9 (val), RestyleSessionTelemetry (upval), u13 (val)
            if u9 == true then
                RestyleSessionTelemetry.filterChanged(u13 == true)
            end
        end,
        v8
    )

    v8 = {u42}
    React.useEffect(
        function() -- Line: 118; upvalues: u42 (val), RestyleSessionTelemetry (upval), u47 (val)
            if u42 then
                RestyleSessionTelemetry.popoverOpened()
                return
            end

            RestyleSessionTelemetry.popoverClosed(u47.current or "outside")
        end,
        v8
    )

    v8 = {u38}
    React.useEffect(
        function() -- Line: 125; upvalues: u38 (val), RestyleSessionTelemetry (upval)
            if u38 == 0 then
                RestyleSessionTelemetry.timerExpired()
            end
        end,
        v8
    )

    if not u20 then
        return nil
    end

    return {
        text = {
            restyle = if not FFlagLuaAppCloudClientRobloxRealityNameParam then
                v1.restyle
            else
                FStringLuaAppCloudClientRobloxRealityName,
            timeLeft = v1.timeLeft,
            description = v1.description,
        },
        timeLeft = if not u38 then nil else string.format("%02d:%02d", u38 // 60, u38 % 60),
        isPopoverOpen = u42,
        isRestyleEnabled = u13 == true,
        buttonSize = a1.buttonSize,
        layoutOrder = a1.layoutOrder,
        onChipActivated = v3,
        onPopoverClosed = v4,
        onRestyleToggled = v6,
        onAreaChanged = v5,
    }
end