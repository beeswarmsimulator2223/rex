-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Stores.MarqueeSession.getMarqueeSessionStore
-- Decompile time: 0.59 ms

local createMarqueeSessionStore = require(script.Parent.createMarqueeSessionStore)
local u5 = {}

return {
    getMarqueeSessionStore = function(a1) -- Line: 9; upvalues: u5 (val), createMarqueeSessionStore (val); types: a1: string
        local v1 = u5[a1]

        if v1 ~= nil then
            return v1
        end

        local v2 = createMarqueeSessionStore()
        u5[a1] = v2

        return v2
    end,
    resetMarqueeSessionStores = function() -- Line: 19; upvalues: u5 (val)
        table.clear(u5)
    end,
}