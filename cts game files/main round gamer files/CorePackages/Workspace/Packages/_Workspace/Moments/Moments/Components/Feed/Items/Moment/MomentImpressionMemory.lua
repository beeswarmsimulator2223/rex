-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentImpressionMemory
-- Decompile time: 3.81 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VerticalPager = require(Moments.Components.VerticalPager)
local useSignalState = SignalsReact.useSignalState
local useVerticalPager = VerticalPager.useVerticalPager
local usePagerItem = VerticalPager.usePagerItem
local u24 = React.createContext(nil)

return table.freeze({
    Provider = function(a1)
        -- Line: 39
        -- upvalues: useVerticalPager (val), usePagerItem (val), React (val), Signals (val), useSignalState (val)
        -- upvalues: u24 (val)
        -- types: a1: table
        local u2 = useVerticalPager()
        local item = usePagerItem().item
        local u9 = React.useRef({})
        local v1 = React.useCallback(
            function(a1) -- Line: 44; upvalues: u9 (val); types: a1: string
                local v1 = u9.current[a1]

                if v1 == nil then
                    u9.current[a1] = {current = false}
                end

                return v1
            end,
            {}
        )
        local v2 = {u2, item}
        local u24_2 = useSignalState(
            (React.useMemo(
                function() -- Line: 53; upvalues: Signals (upval), item (val), u2 (val)
                    return Signals.createComputed(function(a1) -- Line: 54; upvalues: item (upval), u2 (upval)
                        local v1 = false

                        if item ~= nil then
                            v1 = (u2.store.getCurrentItem(a1)) == item
                        end

                        return v1
                    end)
                end,
                v2
            ))
        )
        local v3 = {u24_2}

        React.useEffect(
            function() -- Line: 60; upvalues: u24_2 (val), u9 (val)
                if u24_2 then
                    return
                end

                for i, j in u9.current do
                    j.current = false
                end
            end,
            v3
        )

        return React.createElement(
            u24.Provider,
            {value = v1},
            a1.children
        )
    end,
    useImpressionRef = function(a1) -- Line: 76; upvalues: React (val), u24 (val); types: a1: string
        local v1 = React.useContext(u24)
        local v2 = React.useRef(false)

        if v1 ~= nil then
            return (v1(a1))
        end

        return v2
    end,
})