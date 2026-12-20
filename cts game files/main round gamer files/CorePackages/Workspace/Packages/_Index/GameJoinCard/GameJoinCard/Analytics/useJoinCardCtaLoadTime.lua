-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Analytics.useJoinCardCtaLoadTime
-- Decompile time: 1.92 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local GameJoinCardTTI = require(GameJoinCard.Telemetry.GameJoinCardTTI)
local useGameJoinCardAnalytics = require(script.Parent.useGameJoinCardAnalytics)
local FFlagGameJoinCardOptionalActions = require(Parent.SharedFlags).FFlagGameJoinCardOptionalActions
local FFlagGameJoinCardContent = (require(Parent.SharedFlags)).FFlagGameJoinCardContent

return function(a1)
    -- Line: 46
    -- upvalues: React (val), FFlagGameJoinCardOptionalActions (val), FFlagGameJoinCardContent (val)
    -- upvalues: GameJoinCardTTI (val), useGameJoinCardAnalytics (val)
    -- types: a1: table
    local u5 = React.useRef(tick())
    local u9 = React.useRef(nil)
    local u13 = React.useRef(false)
    local u17 = React.useRef(false)
    local u21 = React.useRef(a1.ctaType)
    u21.current = a1.ctaType
    local u26 = React.useRef(a1.wasCached)
    u26.current = a1.wasCached

    React.useEffect(
        function()
            -- Line: 58
            -- upvalues: FFlagGameJoinCardOptionalActions (upval), FFlagGameJoinCardContent (upval), a1 (val), u13 (val)
            -- upvalues: u9 (val), GameJoinCardTTI (upval), u17 (val), u5 (val), useGameJoinCardAnalytics (upval)
            -- upvalues: u21 (val), u26 (val)
            local current, v1

            if not FFlagGameJoinCardOptionalActions and not FFlagGameJoinCardContent then
                if not u13.current then
                    u13.current = true
                    u9.current = GameJoinCardTTI.consumeMobileCardClickStartMs()
                end

                if not u17.current and not a1.isLoading then
                    u17.current = true
                    v1 = tick() * 1000
                    current = u9.current or u5.current * 1000

                    useGameJoinCardAnalytics.logJoinCardCtaLoadTime({
                        durationMs = v1 - current,
                        ctaType = u21.current,
                        wasCached = u26.current == true,
                    })

                    return
                end

                return
            end

            if a1.isDisabled then
                return
            end

            if not u13.current then
                u13.current = true
                u9.current = GameJoinCardTTI.consumeMobileCardClickStartMs()
            end

            if not u17.current and not a1.isLoading then
                u17.current = true
                v1 = tick() * 1000
                current = u9.current or u5.current * 1000

                useGameJoinCardAnalytics.logJoinCardCtaLoadTime({
                    durationMs = v1 - current,
                    ctaType = u21.current,
                    wasCached = u26.current == true,
                })
            end
        end,
        {
            a1.isLoading,
            if FFlagGameJoinCardOptionalActions then
                a1.isDisabled
            else
                if not FFlagGameJoinCardContent then nil else a1.isDisabled,
        }
    )
end