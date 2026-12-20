-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.VerticalPagerContext
-- Decompile time: 2.02 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.Types)

local createPagerStore = require(script.Parent.createPagerStore)

local function noop() -- Line: 24
end

local v1 = Signals.createSignal(1)
local Idle = Signals.createSignal("Idle")
local v2 = Signals.createSignal(false)
local u39 = React.createContext({
    store = createPagerStore(),
    getActiveIndex = v1,
    getScrollState = Idle,
    scrollToIndex = noop,
    next = noop,
    previous = noop,
    removeItem = noop,
})
local u42 = React.createContext({index = 0, getIsActive = v2, getIsVisible = v2})

return {
    VerticalPagerContext = u39,
    PagerItemContext = u42,
    useVerticalPager = function() -- Line: 61; upvalues: React (val), u39 (val)
        return (React.useContext(u39))
    end,
    usePagerItem = function() -- Line: 75; upvalues: React (val), u42 (val)
        return (React.useContext(u42))
    end,
    useIsPagerItemActive = function() -- Line: 84; upvalues: React (val), u42 (val), SignalsReact (val)
        return SignalsReact.useSignalState((React.useContext(u42)).getIsActive)
    end,
}