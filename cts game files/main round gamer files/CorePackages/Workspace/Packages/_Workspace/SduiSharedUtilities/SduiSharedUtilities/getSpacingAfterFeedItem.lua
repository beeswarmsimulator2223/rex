-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.getSpacingAfterFeedItem
-- Decompile time: 1.15 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
require(Parent.SduiCoreSystem)

local FFlagSduiSamePoolFeedItemSpacing = require(Parent.SharedFlags).FFlagSduiSamePoolFeedItemSpacing

return function(a1, a2, a3, a4, a5)
    -- Line: 13
    -- upvalues: FFlagSduiSamePoolFeedItemSpacing (val)
    -- types: a1: number?, a2: number, a3: number?, a4: number?
    if a1 == nil then
        return nil
    end

    if FFlagSduiSamePoolFeedItemSpacing
        and a4 ~= nil
        and a5 ~= nil
        and a5.continuesPreviousSection == true then
        return a4
    end

    if a2 == 1 and a3 ~= nil and a3 >= 0 then
        return a3
    end

    return a1
end