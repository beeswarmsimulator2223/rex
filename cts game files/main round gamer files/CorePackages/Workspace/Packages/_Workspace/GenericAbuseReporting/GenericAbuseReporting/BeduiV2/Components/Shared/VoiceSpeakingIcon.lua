-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Shared.VoiceSpeakingIcon
-- Decompile time: 5.78 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

local function useDelayedFalse(a1, a2) -- Line: 22; upvalues: React (val); types: a1: boolean, a2: number
    local v1, u6 = React.useState(a1)
    local v2 = {a1, a2}

    React.useEffect(
        function() -- Line: 25; upvalues: a1 (val), u6 (val), a2 (val)
            if a1 then
                u6(true)
                return
            end

            local u7 = task.delay(
                a2,
                function() -- Line: 31; upvalues: u6 (upval)
                    u6(false)
                end
            )

            return function() -- Line: 35; upvalues: u7 (val)
                task.cancel(u7)
            end
        end,
        v2
    )

    return v1
end

local function useOscillatingWidth(a1, a2, a3)
    -- Line: 46
    -- upvalues: React (val)
    -- types: a1: boolean, a2: number, a3: number
    local v1, u7 = React.useState(a3)
    local v2 = {a1, a2, a3}

    React.useEffect(
        function() -- Line: 49; upvalues: a1 (val), u7 (val), a3 (val), a2 (val)
            local scheduleNext

            if not a1 then
                u7(a3)
                return
            end

            local u4 = nil

            function scheduleNext()
                -- Line: 56
                -- upvalues: u4 (ref), a2 (upval), a3 (upval), u7 (upval), scheduleNext (val)
                u4 = task.delay(
                    0.15,
                    function() -- Line: 57; upvalues: a2 (upval), a3 (upval), u7 (upval), scheduleNext (upval)
                        local v1 = a2 + math.random() * (a3 - a2)
                        u7(v1)
                        scheduleNext()
                    end
                )
            end

            u4 = task.delay(
                0.15,
                function() -- Line: 57; upvalues: a2 (upval), a3 (upval), u7 (upval), scheduleNext (val)
                    local v1 = a2 + math.random() * (a3 - a2)
                    u7(v1)
                    scheduleNext()
                end
            )

            return function() -- Line: 65; upvalues: u4 (ref)
                if u4 then
                    task.cancel(u4)
                end
            end
        end,
        v2
    )

    if a1 then
        return v1
    end

    return a3
end

return React.memo(function(a1)
    -- Line: 80
    -- upvalues: useTokens (val), SignalsReact (val), useDelayedFalse (val), useOscillatingWidth (val), React (val)
    -- upvalues: View (val), Icon (val), IconName (val), IconVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local Time_1000 = v1.Time.Time_1000
    local v2 = useDelayedFalse(SignalsReact.useSignalState(a1.isSpeakingSignal), Time_1000)

    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.layoutOrder},
        {
            GreenFilledIconContainer = if not v2 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        ClipsDescendants = true,
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Size = UDim2.fromScale(useOscillatingWidth(v2, 0.2, 1), 1),
                    },
                    {
                        GreenFilledIcon = React.createElement(
                            Icon,
                            {
                                name = IconName.Speaker,
                                variant = IconVariant.Filled,
                                style = v1.Color.System.Success,
                            }
                        ),
                    }
                ),
            Icon = React.createElement(
                Icon,
                {name = IconName.Speaker, style = v1.Color.Content.Default}
            ),
        }
    )
end)