-- Script path: game:GetService("CorePackages").Packages._Index.Graphing.Graphing.Util.useViewportBinding
-- Decompile time: 2.37 ms

local Graphing = script:FindFirstAncestor("Graphing")
local Parent = Graphing.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local CanvasContext = require(Graphing.CanvasContext)

require(Graphing.Types)

return {
    useViewportBinding = function(a1, a2)
        -- Line: 10
        -- upvalues: React (val), CanvasContext (val), Signals (val), SignalsReact (val)
        -- types: a1: function, a2: table?
        local u5 = React.useContext(CanvasContext)
        local viewportRectGetter = u5.viewportRectGetter
        local v1 = {viewportRectGetter}

        if a2 then
            for i, j in a2 do
                table.insert(v1, j)
            end
        end

        return SignalsReact.useSignalBinding(
            (React.useMemo(
                function() -- Line: 21; upvalues: Signals (upval), viewportRectGetter (val), a1 (val), u5 (val)
                    return Signals.createComputed(function(a1_2)
                        -- Line: 22
                        -- upvalues: viewportRectGetter (upval), a1 (upval), u5 (upval)
                        viewportRectGetter(a1_2)
                        return a1(u5)
                    end)
                end,
                v1
            ))
        )
    end,
    useViewportVisibility = function(a1, a2)
        -- Line: 31
        -- upvalues: React (val), CanvasContext (val), Signals (val), SignalsReact (val)
        -- types: a1: function, a2: table?
        local u5 = React.useContext(CanvasContext)
        local viewportRectGetter = u5.viewportRectGetter
        local v1 = {viewportRectGetter}

        if a2 then
            for i, j in a2 do
                table.insert(v1, j)
            end
        end

        return SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 42; upvalues: Signals (upval), viewportRectGetter (val), a1 (val), u5 (val)
                    return Signals.createComputed(function(a1_2)
                        -- Line: 43
                        -- upvalues: viewportRectGetter (upval), a1 (upval), u5 (upval)
                        viewportRectGetter(a1_2)
                        return a1(u5)
                    end)
                end,
                v1
            ))
        )
    end,
}