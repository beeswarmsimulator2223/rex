-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiHeroUnit
-- Decompile time: 3.60 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local HeroUnitContainer = (require(Parent.DiscoveryHeroUnit)).HeroUnitContainer
local SduiAttributionRow = require(Parent.SduiSharedContent).SduiAttributionRow
local SduiTextPill = require(ServerDrivenUi.Content.SduiTextPill)

require(Parent.SduiCoreSystem)

return React.memo(function(a1)
    -- Line: 103
    -- upvalues: React (val), SduiAttributionRow (val), SduiTextPill (val), Cryo (val), HeroUnitContainer (val)
    -- types: a1: table
    local children = a1.children
    local useMemo = React.useMemo
    local v1 = {a1.asset, a1.ctaButtonComponent, a1.sduiContext, a1.onActivated}
    local u10 = useMemo(
        function() -- Line: 108; upvalues: a1 (val), React (upval), SduiAttributionRow (upval)
            if a1.asset then
                return React.createElement(
                    SduiAttributionRow,
                    {
                        image = a1.asset.image,
                        title = a1.asset.title,
                        subtitle = a1.asset.subtitle,
                        rightButtonContent = a1.ctaButtonComponent,
                        sduiContext = a1.sduiContext,
                        onActivated = a1.onActivated,
                    }
                )
            end

            return nil
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v2 = {a1.badgeText, a1.sduiContext}
    local u17 = useMemo_2(
        function() -- Line: 124; upvalues: a1 (val), React (upval), SduiTextPill (upval)
            if a1.badgeText then
                return React.createElement(
                    SduiTextPill,
                    {sduiContext = a1.sduiContext, text = a1.badgeText}
                )
            end

            return nil
        end,
        v2
    )

    return React.createElement(
        HeroUnitContainer,
        React.useMemo(
            function() -- Line: 134; upvalues: Cryo (upval), u10 (val), u17 (val), a1 (val)
                return (Cryo.Dictionary.join(
                    {
                        bottomRowComponent = u10,
                        overlayComponent = u17,
                        sideMargin = a1.pageSideMargin,
                    },
                    a1
                ))
            end,
            {a1, u10, u17, a1.pageSideMargin}
        ),
        children
    )
end)