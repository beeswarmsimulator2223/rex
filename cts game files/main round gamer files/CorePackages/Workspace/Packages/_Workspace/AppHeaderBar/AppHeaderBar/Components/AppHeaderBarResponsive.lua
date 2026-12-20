-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar.Components.AppHeaderBarResponsive
-- Decompile time: 8.20 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local Responsive = require(Parent.Responsive)
local AppHeaderBarComponent = require(script.Parent.AppHeaderBarComponent)
local useStyle = UIBlox.Core.Style.useStyle
local useBreakpointXOrLarger = Responsive.useBreakpointXOrLarger
local usePreferredInput = Responsive.usePreferredInput

require(Parent_2.Types)

return function(a1)
    -- Line: 20
    -- upvalues: useBreakpointXOrLarger (val), Responsive (val), usePreferredInput (val), useStyle (val), React (val)
    -- upvalues: Cryo (val), AppHeaderBarComponent (val)
    local u5 = useBreakpointXOrLarger(Responsive.Keys.Medium)
    local u10 = useBreakpointXOrLarger(Responsive.Keys.Large)
    local u17 = usePreferredInput() == Responsive.Input.Directional
    local Tokens = useStyle().Tokens
    local titleFontStyle = a1.titleFontStyle
    local shouldRenderTitle = a1.shouldRenderTitle
    local shouldRenderCenter = a1.shouldRenderCenter
    local isTitleCentered = a1.isTitleCentered
    local utilitiesGap = a1.utilitiesGap
    local paddingTop = a1.paddingTop
    local paddingBottom = a1.paddingBottom
    local onMedia = a1.onMedia

    return React.createElement(
        AppHeaderBarComponent,
        (Cryo.Dictionary.join(
            a1,
            (React.useMemo(
                function()
                    -- Line: 37
                    -- upvalues: u10 (val), u17 (val), Cryo (upval), shouldRenderCenter (val), paddingTop (val)
                    -- upvalues: Tokens (val), paddingBottom (val), onMedia (val), shouldRenderTitle (val), u5 (val)
                    -- upvalues: isTitleCentered (val), titleFontStyle (val), utilitiesGap (val)
                    local v1 = {
                        title = if not u10 then nil else if not u17 then nil else Cryo.None,
                    }
                    v1.renderCenter = if not u10 then
                        if not shouldRenderCenter then Cryo.None else nil
                    else
                        if not u17 then nil else if not shouldRenderCenter then Cryo.None else nil
                    v1.renderUserInfo = if not u10 then Cryo.None else nil
                    v1.avatarActionIcon = if not u10 then nil else Cryo.None
                    v1.searchActionIcon = if not u10 then nil else if u17 then nil else Cryo.None
                    v1.paddingTop = if not u10 then
                        nil
                    else
                        if paddingTop then nil else UDim.new(0, Tokens.Size.Size_400)
                    v1.paddingBottom = if not u10 then
                        nil
                    else
                        if paddingBottom then nil else UDim.new(0, Tokens.Size.Size_400)
                    v1.onMedia = if not u10 then
                        nil
                    else
                        if not u17 then nil else if onMedia ~= nil then nil else true

                    if shouldRenderTitle then
                        v1.title = nil
                    end

                    local HeadingLarge = if not u5 then
                        Tokens.Typography.HeadingSmall
                    else
                        if isTitleCentered then
                            Tokens.Typography.HeadingSmall
                        else
                            Tokens.Typography.HeadingLarge
                    v1.titleFontStyle = if not titleFontStyle then HeadingLarge else nil
                    local v2 = if not u5 then
                        UDim.new(0, Tokens.Size.Size_400)
                    else
                        UDim.new(0, Tokens.Size.Size_600)
                    v1.utilitiesGap = if not utilitiesGap then v2 else nil

                    return v1
                end,
                {
                    u5,
                    u10,
                    u17,
                    Tokens,
                    titleFontStyle,
                    shouldRenderCenter,
                    isTitleCentered,
                    utilitiesGap,
                    paddingTop,
                    paddingBottom,
                    onMedia,
                }
            ))
        ))
    )
end