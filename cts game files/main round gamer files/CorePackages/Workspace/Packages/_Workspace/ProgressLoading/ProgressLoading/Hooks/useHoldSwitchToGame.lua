-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Hooks.useHoldSwitchToGame
-- Decompile time: 4.50 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local PregameSwitchBlockers = require(ProgressLoading.Stores.PregameSwitchBlockers)
local PregameSwitchHoldTelemetry = require(ProgressLoading.PregameSwitchHoldTelemetry)

return function(a1, a2)
    -- Line: 20
    -- upvalues: SignalsReact (val), PregameSwitchBlockers (val), React (val), PregameSwitchHoldTelemetry (val)
    -- types: a1: boolean, a2: userdata?
    local v1 = SignalsReact.useSignalState(PregameSwitchBlockers.getIsBlocked)
    local u10 = React.useRef(false)
    u10.current = not a1 or v1
    local u16 = a1

    if u16 then
        u16 = v1

        if u16 then
            u16 = a2 ~= nil
        end
    end

    local v2 = {u16, a2}
    React.useEffect(
        function() -- Line: 27; upvalues: u16 (val), a2 (val), PregameSwitchHoldTelemetry (upval), u10 (val)
            if not u16 then
                return
            end

            local u1 = a2
            u1:SetSwitchToGameHeld(true)

            local u7 = os.clock()
            PregameSwitchHoldTelemetry.logHoldStarted()

            return function()
                -- Line: 36
                -- upvalues: u1 (val), PregameSwitchHoldTelemetry (upval), u10 (upval), u7 (val)
                u1:SetSwitchToGameHeld(false)
                PregameSwitchHoldTelemetry.logHoldEnded(if not u10.current then "released" else "screen_hidden", (math.floor(((os.clock()) - u7) * 1000)))
            end
        end,
        v2
    )

    v2 = {a1}
    React.useEffect(
        function() -- Line: 46; upvalues: a1 (val), PregameSwitchBlockers (upval)
            if not a1 then
                return
            end

            return PregameSwitchBlockers.clear
        end,
        v2
    )
end