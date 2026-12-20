-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitTile
-- Decompile time: 12.11 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local SessionService = game:GetService("SessionService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)

require(AvatarSwitcher.types)

local FFlagAvatarSwitcherUseAvatarInventoryEndpoint = require(Parent.AvatarExperienceFlags).FFlagAvatarSwitcherUseAvatarInventoryEndpoint
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagAXBackgroundsInOutfitThumbnails = (require(Parent.SharedFlags)).FFlagAXBackgroundsInOutfitThumbnails

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: SignalsReact (val), getAvatarSwitcherStore (val), React (val), useTokens (val)
    -- upvalues: addUnifiedEventLogging (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), SessionService (val), Signals (val), Foundation (val)
    -- upvalues: FFlagAvatarSwitcherUseAvatarInventoryEndpoint (val), FFlagAXBackgroundsInOutfitThumbnails (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalState(getAvatarSwitcherStore)
    local u8 = React.useRef(nil)
    local v1 = useTokens()
    local id = a1.outfitInfo.id
    local useEffect = React.useEffect
    local v2 = {a1.gridPosition, id}

    useEffect(
        function()
            -- Line: 47
            -- upvalues: addUnifiedEventLogging (upval), u8 (val), UnifiedEventLogEnums (upval)
            -- upvalues: UnifiedLoggingSurface (upval), a1 (val), FFlagAXUnifiedEventStrictPayloads (upval), id (val)
            -- upvalues: SessionService (upval)
            task.delay(
                0,
                function()
                    -- Line: 50
                    -- upvalues: addUnifiedEventLogging (upval), u8 (upval), UnifiedEventLogEnums (upval)
                    -- upvalues: UnifiedLoggingSurface (upval), a1 (upval), FFlagAXUnifiedEventStrictPayloads (upval)
                    -- upvalues: id (upval), SessionService (upval)
                    local v1 = addUnifiedEventLogging
                    local v2 = {
                        elementName = "OUTFIT_TILE",
                        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                        surface = UnifiedLoggingSurface.IN_EXPERIENCE_AVATAR_SWITCHER,
                        gridPositionRow = a1.gridPosition.row,
                        gridPositionColumn = a1.gridPosition.column,
                        itemId = if not FFlagAXUnifiedEventStrictPayloads then
                            id
                        else
                            if not id then nil else tostring(id),
                    }
                    local v3 = {sessionTagName = SessionService:GetSessionTag("level2a")}

                    v1(u8, v2, v3)
                end
            )
        end,
        v2
    )

    v2 = {u4, id}
    local v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 66; upvalues: Signals (upval), id (val), u4 (val)
                return Signals.createComputed(function(a1) -- Line: 67; upvalues: id (upval), u4 (upval)
                    local v1 = false

                    if id ~= nil then
                        v1 = (u4.getSelectedOutfitId(a1)) == id
                    end

                    return v1
                end)
            end,
            v2
        ))
    )
        and not a1.disabled
    local v4 = {u4, id}
    v2 = React.useCallback(
        function() -- Line: 73; upvalues: u4 (val), id (val)
            u4.selectOutfit(id)
        end,
        v4
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v5 = {
        tag = "col gap-small auto-y size-full-0",
        GroupTransparency = if not a1.disabled then nil else 0.5,
        LayoutOrder = a1.LayoutOrder,
    }
    local v6 = {}
    local v7 = id

    if v7 then
        local createElement_2 = React.createElement
        local Image = Foundation.Image
        local v8 = {LayoutOrder = 1}
        local v9 = {}
        local v10 = if not FFlagAvatarSwitcherUseAvatarInventoryEndpoint then
            "radius-medium bg-shift-200"
        else
            "radius-medium bg-shift-200 padding-small"
        v9[v10] = true
        v9["stroke-standard stroke-system-contrast"] = v3
        v8.tag = v9
        v8.Size = UDim2.fromScale(1, 1.5)
        v8.SizeConstraint = Enum.SizeConstraint.RelativeXX
        v9 = if not FFlagAXBackgroundsInOutfitThumbnails then
            ("rbxthumb://type=Outfit&id=%*&w=150&h=150"):format(id)
        else
            ("rbxthumb://type=Outfit&id=%*&w=150&h=150&includeBackground=true"):format(id)
        v8.Image = v9
        v8.ScaleType = Enum.ScaleType.Crop
        v8.onActivated = if not a1.disabled then v2 else nil
        v8.ref = u8
        v7 = createElement_2(
            Image,
            v8,
            {
                WarningIcon = FFlagAvatarSwitcherUseAvatarInventoryEndpoint
                    and a1.outfitInfo.hasWarning
                        and React.createElement(
                            Foundation.Image,
                            {
                                tag = "size-500",
                                Image = "icons/actions/info",
                                imageStyle = if v3 then nil else {Transparency = 0.5},
                            }
                        ),
            }
        )
    end

    v6.Thumbnail = v7
    v6.ThumbnailShimmer = not id
        and React.createElement(
            Foundation.View,
            {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1.5),
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
            },
            {
                Shimmer = React.createElement(
                    Foundation.Skeleton,
                    {Size = UDim2.fromScale(1, 1)}
                ),
            }
        )
    local name = a1.outfitInfo.name
        and React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-align-x-left text-title-small content-emphasis text-wrap",
                LayoutOrder = 2,
                Text = a1.outfitInfo.name,
            }
        )
    v6.NameLabel = name
    v6.NameLabelShimmer = not a1.outfitInfo.name
        and React.createElement(
            Foundation.Skeleton,
            {LayoutOrder = 2, Size = UDim2.new(1, 0, 0, v1.FontSize.FontSize_300)}
        )

    return (createElement(View, v5, v6))
end)