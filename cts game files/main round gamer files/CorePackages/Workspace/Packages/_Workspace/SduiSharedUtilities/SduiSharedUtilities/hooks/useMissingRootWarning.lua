-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useMissingRootWarning
-- Decompile time: 2.35 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)
local SduiPageAnalytics = require(SduiSharedUtilities.SduiPageAnalytics)
local SduiRetryPolicy = require(SduiSharedUtilities.SduiRetryPolicy)

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), SduiRetryPolicy (val), getSduiApiStore (val), SduiPageAnalytics (val)
    -- types: a1: string
    local u5 = React.useRef(a2)
    u5.current = a2
    local u7 = a2 ~= nil
    local v1 = {a1, u7}

    React.useEffect(
        function()
            -- Line: 13
            -- upvalues: u7 (val), SduiRetryPolicy (upval), u5 (val), getSduiApiStore (upval), SduiPageAnalytics (upval)
            -- upvalues: a1 (val)
            if u7 then
                return
            end

            local u1 = nil
            u1 = task.delay(
                SduiRetryPolicy.getFetchTimeoutSec() + 2,
                function()
                    -- Line: 18
                    -- upvalues: u1 (ref), u5 (upval), getSduiApiStore (upval), SduiPageAnalytics (upval), a1 (upval)
                    u1 = nil

                    if u5.current == nil then
                        local v1 = getSduiApiStore()
                        SduiPageAnalytics.sendMissingRoot(a1, v1.getData(a1).status(false), v1.isInFlight(a1))
                    end
                end
            )

            return function() -- Line: 29; upvalues: u1 (ref)
                if u1 then
                    task.cancel(u1)

                    u1 = nil
                end
            end
        end,
        v1
    )
end