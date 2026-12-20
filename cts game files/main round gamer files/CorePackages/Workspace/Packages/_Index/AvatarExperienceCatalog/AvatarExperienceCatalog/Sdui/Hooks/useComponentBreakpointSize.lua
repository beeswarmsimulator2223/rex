-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.Hooks.useComponentBreakpointSize
-- Decompile time: 4.86 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local getBreakpointFromRowWidth = require(AvatarExperienceCatalog.Utils.getBreakpointFromRowWidth)
local getUIScaleFromTokens = require(AvatarExperienceCatalog.Utils.getUIScaleFromTokens)
local useTokens = require(Parent.Foundation).Hooks.useTokens

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)

local GetAXMarketplaceWidgetStore = require(AvatarExperienceCatalog.Stores.GetAXMarketplaceWidgetStore)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXSduiFeedPublishesBreakpoint = AvatarExperienceFlags.FFlagAXSduiFeedPublishesBreakpoint
local FFlagAXMarketplaceBreakpointMismatchCounter = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointMismatchCounter

return function(a1, a2)
    -- Line: 36
    -- upvalues: useTokens (val), getUIScaleFromTokens (val), GetAXMarketplaceWidgetStore (val), useSignalState (val)
    -- upvalues: React (val), FFlagAXMarketplaceBreakpointMismatchCounter (val)
    -- upvalues: FFlagAXSduiFeedPublishesBreakpoint (val), getBreakpointFromRowWidth (val)
    -- types: a1: number?, a2: table?
    local u6 = getUIScaleFromTokens((useTokens()))
    local u8 = if a1 == nil then 0.2 else a1
    local horizontalInset = if not a2 then
        0
    else
        if not a2.horizontalInset then 0 else a2.horizontalInset
    local u18 = false

    if a2 ~= nil then
        u18 = a2.publishToStore == true
    end

    local measurementSource = if not a2 then
        ""
    else
        if not a2.measurementSource then "" else a2.measurementSource
    local u25 = GetAXMarketplaceWidgetStore(false)
    local v1 = useSignalState(u25.getScreenSize)
    local v2, u33 = React.useState(nil)
    local u37 = React.useRef(nil)
    local u43 = if not FFlagAXMarketplaceBreakpointMismatchCounter then nil else React.useRef(false)

    React.useEffect(
        function() -- Line: 64; upvalues: u37 (val)
            return function() -- Line: 65; upvalues: u37 (upval)
                if u37.current then
                    task.cancel(u37.current)

                    u37.current = nil
                end
            end
        end,
        {}
    )

    local v3 = React.useCallback(
        function(a1)
            -- Line: 74
            -- upvalues: FFlagAXSduiFeedPublishesBreakpoint (upval), horizontalInset (val)
            -- upvalues: getBreakpointFromRowWidth (upval), u6 (val), u37 (val), u8 (val)
            -- upvalues: FFlagAXMarketplaceBreakpointMismatchCounter (upval), u43 (val), measurementSource (val)
            -- upvalues: u25 (val), u18 (val), u33 (val)
            -- types: a1: userdata
            local X = a1.AbsoluteSize.X

            if FFlagAXSduiFeedPublishesBreakpoint and horizontalInset > 0 then
                X = math.max(X - horizontalInset, 0)
            end

            local u16 = getBreakpointFromRowWidth(X, u6)

            if u37.current then
                task.cancel(u37.current)
            end

            u37.current = task.delay(
                u8,
                function()
                    -- Line: 83
                    -- upvalues: u37 (upval), FFlagAXMarketplaceBreakpointMismatchCounter (upval), u43 (upval)
                    -- upvalues: measurementSource (upval), u25 (upval), u16 (val)
                    -- upvalues: FFlagAXSduiFeedPublishesBreakpoint (upval), u18 (upval), u33 (upval)
                    u37.current = nil

                    if FFlagAXMarketplaceBreakpointMismatchCounter
                        and u43
                        and measurementSource ~= ""
                        and not u43.current then
                        u43.current = true
                        u25.reportMeasuredBreakpoint(u16, measurementSource)
                    end

                    if FFlagAXSduiFeedPublishesBreakpoint and u18 then
                        u25.setScreenSize(u16)
                    end

                    u33(u16)
                end
            )
        end,
        if FFlagAXSduiFeedPublishesBreakpoint then
            {u6, u8, horizontalInset, u18, measurementSource, u25}
        else
            if not FFlagAXMarketplaceBreakpointMismatchCounter then
                {u6, u8}
            else
                {u6, u8, horizontalInset, u18, measurementSource, u25}
    )

    return if v2 == nil then v1 else v2, v3
end