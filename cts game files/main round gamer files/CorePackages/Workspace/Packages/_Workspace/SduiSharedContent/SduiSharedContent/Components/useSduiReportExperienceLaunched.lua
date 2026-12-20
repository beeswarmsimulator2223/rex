-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useSduiReportExperienceLaunched
-- Decompile time: 2.06 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)

require(Parent.SduiCoreSystem)

local sduiReportGamePlayIntent = require(script.Parent.sduiReportGamePlayIntent)
local HoverTileCoordinator = require(Parent.GameTile).HoverTileCoordinator
local FFlagSduiResetHoverOnExperienceLaunch = (require(Parent.SharedFlags)).FFlagSduiResetHoverOnExperienceLaunch

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 14
    -- upvalues: React (val), FFlagSduiResetHoverOnExperienceLaunch (val), HoverTileCoordinator (val)
    -- upvalues: sduiReportGamePlayIntent (val)
    -- types: a3: string, a4: string?, a5: string?, a7: string?
    return React.useCallback(
        function(a1_2)
            -- Line: 27
            -- upvalues: FFlagSduiResetHoverOnExperienceLaunch (upval), HoverTileCoordinator (upval)
            -- upvalues: sduiReportGamePlayIntent (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val), a6 (val)
            -- upvalues: a7 (val)
            -- types: a1_2: string?
            if FFlagSduiResetHoverOnExperienceLaunch then
                HoverTileCoordinator.default:reset()
            end

            sduiReportGamePlayIntent({
                sduiContext = a1,
                analyticsContext = a2,
                universeId = a3,
                placeId = a4,
                rootPlaceId = a5,
                appliedFilters = a6,
                launchData = a7,
                actionType = a1_2,
            })
        end,
        {
            a1.dependencies.eventIngest,
            a2,
            a3,
            a4,
            a5,
            a6,
            a7,
            a1.dependencies.sessionService,
            a1,
        }
    )
end