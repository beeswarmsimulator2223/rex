-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.createPostInsightsPageStore
-- Decompile time: 1.36 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local Signals = require(Parent.Signals)
require(Moments.Components.Feed.Items.Moment.createMomentStore)

local createSignal = Signals.createSignal

return function() -- Line: 38; upvalues: createSignal (val)
    local v1, u3 = createSignal(false)
    local v2, u7 = createSignal(nil)

    return {
        getIsOpen = v1,
        getContext = v2,
        open = function(a1) -- Line: 43; upvalues: u7 (val), u3 (val); types: a1: table
            u7(a1)
            u3(true)
        end,
        close = function() -- Line: 48; upvalues: u3 (val)
            u3(false)
        end,
        reset = function() -- Line: 52; upvalues: u3 (val), u7 (val)
            u3(false)
            u7(nil)
        end,
    }
end