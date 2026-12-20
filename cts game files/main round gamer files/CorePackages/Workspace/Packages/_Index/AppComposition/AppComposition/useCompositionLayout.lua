-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppComposition.AppComposition.useCompositionLayout
-- Decompile time: 2.58 ms

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local FFlagAppCompositionContainerWidth = require(Parent.SharedFlags).FFlagAppCompositionContainerWidth

require(AppComposition.AppCompositionTypes)

local CompositionConfig = require(AppComposition.CompositionConfig)
local createBreakpointComputed = require(AppComposition.createBreakpointComputed)
local getGlobalViewportBreakpoint = require(AppComposition.getGlobalViewportBreakpoint)
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 20
    -- upvalues: useTokens (val), FFlagAppCompositionContainerWidth (val), React (val), createBreakpointComputed (val)
    -- upvalues: Display (val), getGlobalViewportBreakpoint (val), SignalsReact (val), CompositionConfig (val)
    local v1
    local u2 = useTokens()

    if not FFlagAppCompositionContainerWidth then
        v1 = nil
    else
        local v2 = {a1}
        v1 = React.useMemo(
            function()
                -- Line: 23
                -- upvalues: a1 (val), createBreakpointComputed (upval), Display (upval)
                -- upvalues: getGlobalViewportBreakpoint (upval)
                if a1 then
                    return (createBreakpointComputed(function(a1_2) -- Line: 25; upvalues: a1 (upval), Display (upval)
                        return (a1(a1_2))
                            / Display.GetDisplayStore(a1_2).getPlatformScale(a1_2)
                    end))
                end

                return getGlobalViewportBreakpoint
            end,
            v2
        )
    end

    local u19 = SignalsReact.useSignalState(if not FFlagAppCompositionContainerWidth then getGlobalViewportBreakpoint else v1)

    return React.useMemo(
        function() -- Line: 35; upvalues: CompositionConfig (upval), u19 (val), u2 (val)
            return CompositionConfig.getBaseConfig(u19, u2)
        end,
        {u19, u2}
    )
end