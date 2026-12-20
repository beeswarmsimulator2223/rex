-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.ReactionEffectsContext
-- Decompile time: 4.66 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)

require(Parent.MomentsCommon)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local usePreferences = Foundation.Hooks.usePreferences
local MAX_CONCURRENT_EXPLOSIONS = (require(script.Parent.reactionsConstants)).MAX_CONCURRENT_EXPLOSIONS
local u28 = React.createContext(nil)

return {
    Context = u28,
    Provider = function(a1)
        -- Line: 56
        -- upvalues: usePreferences (val), React (val), Signals (val), MAX_CONCURRENT_EXPLOSIONS (val), u28 (val)
        -- types: a1: table
        local reducedMotion = usePreferences().reducedMotion
        local u7 = React.useRef(0)
        local u11 = React.useRef(nil)
        local u15 = React.useRef(reducedMotion)
        u15.current = reducedMotion
        local u20 = React.useMemo(
            function() -- Line: 65; upvalues: Signals (upval)
                local v1, v2 = Signals.createSignal({})
                return {get = v1, set = v2}
            end,
            {}
        )

        return React.createElement(
            u28.Provider,
            {
                value = React.useMemo(
                    function()
                        -- Line: 70
                        -- upvalues: u11 (val), u15 (val), u20 (val), MAX_CONCURRENT_EXPLOSIONS (upval), u7 (val)
                        return {
                            spawnExplosion = function(a1, a2)
                                -- Line: 71
                                -- upvalues: u11 (upval), u15 (upval), u20 (upval), MAX_CONCURRENT_EXPLOSIONS (upval)
                                -- upvalues: u7 (upval)
                                -- types: a2: userdata?
                                local current = u11.current

                                if not u15.current and current ~= nil then
                                    local v1 = u20.get(false)
                                    local v2 = #v1

                                    if MAX_CONCURRENT_EXPLOSIONS <= v2 then
                                        return
                                    end

                                    v2 = if a2 == nil then
                                        current.AbsoluteSize / 2
                                    else
                                        a2 - current.AbsolutePosition
                                    local v3 = u7
                                    v3.current = v3.current + 1
                                    v3 = {id = u7.current, reactionType = a1, originLocal = v2}
                                    local v4 = table.clone(v1)

                                    table.insert(v4, v3)
                                    u20.set(v4)
                                end
                            end,
                            getExplosions = u20.get,
                            onExplosionComplete = function(a1) -- Line: 101; upvalues: u20 (upval); types: a1: number
                                local v1 = {}

                                for i, j in (u20.get(false)) do
                                    if j.id ~= a1 then
                                        table.insert(v1, j)
                                    end
                                end

                                u20.set(v1)
                            end,
                            layerRef = u11,
                        }
                    end,
                    {u20}
                ),
            },
            a1.children
        )
    end,
    useReactionEffects = function() -- Line: 125; upvalues: React (val), u28 (val)
        return React.useContext(u28)
    end,
}