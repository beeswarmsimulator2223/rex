-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Analytics.useScrollTelemetryCallback
-- Decompile time: 4.37 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)

require(Parent.UnifiedLogging)

local GetDisplayStore = (require(Parent.Display)).GetDisplayStore
local feedScroll = require(Parent.ScrollTelemetry).feedScroll
local SduiErrors = (require(Parent.SduiCoreSystem)).SduiErrors

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: React (val), SduiErrors (val), GetDisplayStore (val), feedScroll (val)
    -- types: a1: table?, a2: table
    return (React.useCallback(
        function(a1_2, a2_2, a3_2)
            -- Line: 23
            -- upvalues: a1 (val), a2 (val), a3 (val), SduiErrors (upval), GetDisplayStore (upval), feedScroll (upval)
            -- types: a1_2: number, a2_2: number, a3_2: number
            if a1 and a1.current ~= nil and a2.current then
                local current = a2.current
                local ScrollingDirection = a1.current.ScrollingDirection
                local X = 0

                if ScrollingDirection == Enum.ScrollingDirection.X then
                    X = a1.current.AbsoluteSize.X
                elseif ScrollingDirection ~= Enum.ScrollingDirection.Y then
                    a3.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.InvalidScrollDirection,
                        {
                            name = ("%*"):format(current.collectionId),
                            message = ("Direction %* is an unsupported option for feedScroll event"):format(ScrollingDirection.Name),
                        },
                        a3.appPage
                    )
                else
                    X = a1.current.AbsoluteSize.Y
                end

                local v1 = GetDisplayStore(false).getViewportSize(false)
                local v2 = {
                    distance = a1_2,
                    screenSizeX = v1.X,
                    screenSizeY = v1.Y,
                    scrollAreaSize = X,
                    scrollDepth = if not (X > 0) then nil else a1_2 / X,
                    startDepth = if not (X > 0) then nil else a3_2 / X,
                    startPos = a3_2,
                    scrollDuration = a2_2,
                    sortPos = current.collectionPosition,
                    gameSetTypeId = tostring(current.collectionId),
                }

                feedScroll(a3.dependencies.eventIngest, a3.appPage, ScrollingDirection, v2)
            end
        end,
        {a3, a2, a1}
    ))
end