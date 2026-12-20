-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.ChatPreset
-- Decompile time: 1.32 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScrollPolicy = require(ViewRecycler.Core.Enums.AutoScrollPolicy)
local ReachedThreshold = require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)
local ScrollAlignment = require(ViewRecycler.Core.Enums.ScrollAlignment)

return table.freeze({
    create = function(a1)
        -- Line: 25
        -- upvalues: ReachedThreshold (val), ScrollAlignment (val), AutoScrollPolicy (val)
        -- types: a1: table?
        local v1 = a1 ~= nil and a1.startReachedThreshold or 0
        local v2 = a1 ~= nil and a1.endReachedThreshold or 1

        ReachedThreshold.validate(v1, "ChatPreset: startReachedThreshold")

        local v3 = a1 ~= nil and a1.autoScrollThreshold or 1
        ReachedThreshold.validate(v2, "ChatPreset: endReachedThreshold")
        ReachedThreshold.validate(v3, "ChatPreset: autoScrollThreshold")

        return table.freeze({
            preserveScrollPositionOnChange = true,
            initialScrollAlignment = ScrollAlignment.End,
            contentAlignment = ScrollAlignment.End,
            autoScrollOnChange = AutoScrollPolicy.WhenAtEnd,
            autoScrollThreshold = v3,
            startReachedThreshold = v1,
            endReachedThreshold = v2,
        })
    end,
})