-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentContext
-- Decompile time: 4.46 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local MomentsCommon = require(Parent.MomentsCommon)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local createMomentStore = require(script.Parent.createMomentStore)
local MediaPreloadProvider = MomentsCommon.Media.MediaPreloadProvider
local u29 = {duration = 0.08, easingStyle = Enum.EasingStyle.Quad}
local u33 = React.createContext(nil)

return table.freeze({
    Context = u33,
    Provider = function(a1)
        -- Line: 54
        -- upvalues: React (val), createMomentStore (val), GetFFlagMomentsRenderPostAssets (val)
        -- upvalues: MediaPreloadProvider (val), Signals (val), ReactOtter (val), u29 (val), u33 (val)
        -- types: a1: table
        local data = a1.data
        local useMemo = React.useMemo
        local v1 = {if not GetFFlagMomentsRenderPostAssets() then nil else a1.dataVersion or false}
        local u15 = useMemo(
            function() -- Line: 60; upvalues: createMomentStore (upval), data (val)
                return createMomentStore(data)
            end,
            v1
        )
        local u18 = MediaPreloadProvider.useMediaControllerProvider()
        local u22, u23 = React.useState(nil)
        local useEffect = React.useEffect
        local v2 = {data.momentId, u18}

        useEffect(
            function() -- Line: 67; upvalues: Signals (upval), u18 (val), data (val), u23 (val)
                return (Signals.createEffect(function(a1) -- Line: 68; upvalues: u18 (upval), data (upval), u23 (upval)
                    if u18 == nil then
                        return
                    end

                    local v1 = (u18.getControllerMap(a1))[data.momentId]

                    if v1 == nil then
                        return
                    end

                    u23(v1)
                end))
            end,
            v2
        )

        local u35, u36 = ReactOtter.useAnimatedBinding(0)
        local v3 = {u15}

        React.useEffect(
            function() -- Line: 86; upvalues: Signals (upval), u15 (val), u36 (val), ReactOtter (upval), u29 (upval)
                return (Signals.createEffect(function(a1)
                    -- Line: 87
                    -- upvalues: u15 (upval), u36 (upval), ReactOtter (upval), u29 (upval)
                    local v1 = if not (u15.getIsScrubbing(a1)) then 0 else 1
                    u36(ReactOtter.ease(v1, u29))
                end))
            end,
            v3
        )

        return React.createElement(
            u33.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 95; upvalues: data (val), u22 (val), u15 (val), u35 (val)
                        return {
                            momentId = data.momentId,
                            controller = u22,
                            store = u15,
                            animationRatio = u35,
                        }
                    end,
                    {data.momentId, u22, u15, u35}
                ),
            },
            a1.children
        )
    end,
    useMoment = function() -- Line: 114; upvalues: React (val), u33 (val)
        local v1 = React.useContext(u33)

        if v1 == nil then
            error("useMoment must be used within a MomentProvider")
        end

        return v1
    end,
    SCRUB_FADE_SECONDS = u29.duration,
})