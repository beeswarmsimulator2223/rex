-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useCollectionAnalyticsContext
-- Decompile time: 1.96 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.UnifiedLogging)

local SduiCollectionAnalyticsBuilder = (require(Parent.SduiCoreSystem)).SduiCollectionAnalyticsBuilder
local u19 = {}

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 20
    -- upvalues: React (val), SduiCollectionAnalyticsBuilder (val), Cryo (val), u19 (val)
    -- types: a3: number, a4: number, a6: number?, a7: boolean?
    local u10 = React.useRef(nil)
    local v1 = {a5, a1, a3, a4, a2, a6}
    u10.current = React.useMemo(
        function()
            -- Line: 36
            -- upvalues: a2 (val), SduiCollectionAnalyticsBuilder (upval), a5 (val), a1 (val), a3 (val), a4 (val)
            -- upvalues: a6 (val)
            return SduiCollectionAnalyticsBuilder.buildAndValidateCollectionAnalyticsData(a5, a1.ancestorAnalyticsData, a1.analyticsData, a2, a3, a4, nil, a2, a6)
        end,
        v1
    )
    v1 = {u10, a1, a7}

    return React.useMemo(
        function() -- Line: 62; upvalues: u10 (val), a1 (val), a7 (val), Cryo (upval), u19 (upval)
            local function v1() -- Line: 63; upvalues: u10 (upval)
                return u10.current
            end

            if a1 and a7 then
                a1.getCollectionData = v1
            end

            return Cryo.Dictionary.join(
                a1 or u19,
                {getCollectionData = v1}
            )
        end,
        v1
    ), u10
end