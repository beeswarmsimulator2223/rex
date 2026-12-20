-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useFeedVideoScrollCallbacks
-- Decompile time: 2.85 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)

require(Parent.VideoUtils)

local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = (require(Parent.SharedFlags)).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll

return function(a1) -- Line: 20; upvalues: React (val), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val)
    local v1 = {a1}
    local v2 = {a1}

    return (React.useCallback(
        function() -- Line: 23; upvalues: a1 (val), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval)
            if a1 then
                a1:onScrollStart()

                if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and a1.suppressDetectorsDuringScroll then
                    a1.setDetectorsUnmounted(true)
                end
            end
        end,
        v1
    )),
        (React.useCallback(
            function(a1_2)
                -- Line: 31
                -- upvalues: a1 (val), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (upval)
                -- types: a1_2: number
                if a1 then
                    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and a1.suppressDetectorsDuringScroll then
                        a1.setDetectorsUnmounted(false)
                    end

                    a1:onScrollSettled("Y", a1_2)
                end
            end,
            v2
        ))
end