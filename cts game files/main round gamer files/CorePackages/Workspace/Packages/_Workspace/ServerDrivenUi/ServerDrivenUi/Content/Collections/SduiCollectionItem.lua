-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiCollectionItem
-- Decompile time: 7.07 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local combineReactTags = require(Parent.RoactUtils).combineReactTags
local VideoUtils = require(Parent.VideoUtils)
local ViewportAutoplayColSpanAttribute = VideoUtils.ViewportAutoplayColSpanAttribute
local ViewportAutoplayCellHorizontalPaddingAttribute = VideoUtils.ViewportAutoplayCellHorizontalPaddingAttribute
local FFlagSduiOptionSelectorAnchorTag = require(Parent.SharedFlags).FFlagSduiOptionSelectorAnchorTag
local FFlagLuaAppSduiSearchResultsVideoPreview = (require(Parent.SharedFlags)).FFlagLuaAppSduiSearchResultsVideoPreview

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: React (val), ImpressionsTagUtility (val), FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- upvalues: ViewportAutoplayColSpanAttribute (val), ViewportAutoplayCellHorizontalPaddingAttribute (val)
    -- upvalues: Cryo (val), FFlagSduiOptionSelectorAnchorTag (val), combineReactTags (val)
    -- types: a1: table
    local v1, v2
    local layoutOrder = a1.layoutOrder
    local size = a1.size
    local position = a1.position
    local anchorPoint = a1.anchorPoint
    local zIndex = a1.zIndex
    local automaticSize = a1.automaticSize
    local innerWrapperSize = a1.innerWrapperSize
    local u11 = React.useRef(nil)
    local useEffect = React.useEffect
    local v3 = {u11, a1.impressionsTag, a1.index}

    useEffect(
        function() -- Line: 54; upvalues: ImpressionsTagUtility (upval), u11 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u11, a1.impressionsTag, a1.index)
            return function() -- Line: 56; upvalues: ImpressionsTagUtility (upval), u11 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u11, a1.impressionsTag, a1.index)
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {a1.impressionsTag, a1.index}
    local v4 = useCallback(
        function(a1_2) -- Line: 61; upvalues: u11 (val), ImpressionsTagUtility (upval), a1 (val)
            u11.current = a1_2

            if a1_2 then
                ImpressionsTagUtility.AddTag(u11, a1.impressionsTag, a1.index)
            end
        end,
        v3
    )
    local u32 = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else React.useRef(nil)

    if FFlagLuaAppSduiSearchResultsVideoPreview then
        local autoplayColSpan = a1.autoplayColSpan
        local autoplayCellHorizontalPadding = a1.autoplayCellHorizontalPadding
        v1 = {autoplayColSpan, autoplayCellHorizontalPadding}

        React.useEffect(
            function()
                -- Line: 72
                -- upvalues: u32 (val), autoplayColSpan (val), ViewportAutoplayColSpanAttribute (upval)
                -- upvalues: ViewportAutoplayCellHorizontalPaddingAttribute (upval), autoplayCellHorizontalPadding (val)
                local current = u32.current

                if current and autoplayColSpan ~= nil then
                    current:SetAttribute(ViewportAutoplayColSpanAttribute, autoplayColSpan)
                    current:SetAttribute(ViewportAutoplayCellHorizontalPaddingAttribute, autoplayCellHorizontalPadding)

                    return function()
                        -- Line: 79
                        -- upvalues: current (val), ViewportAutoplayColSpanAttribute (upval)
                        -- upvalues: ViewportAutoplayCellHorizontalPaddingAttribute (upval)
                        current:SetAttribute(ViewportAutoplayColSpanAttribute, nil)
                        current:SetAttribute(ViewportAutoplayCellHorizontalPaddingAttribute, nil)
                    end
                end

                return nil
            end,
            v1
        )
    end

    local useCallback_2 = React.useCallback
    local v5 = {a1.onItemSizeChanged, a1.index}
    v3 = useCallback_2(
        function(a1_2) -- Line: 86; upvalues: a1 (val); types: a1_2: userdata
            if a1.onItemSizeChanged then
                a1.onItemSizeChanged(a1.index, a1_2)
            end
        end,
        v5
    )
    local children = if innerWrapperSize == nil then
        a1.children
    else
        {
            InnerWrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ref = v4,
                    Size = innerWrapperSize,
                    Position = UDim2.fromScale(0, 0),
                },
                a1.children
            ),
        }

    if a1.minHeightBinding then
        children = Cryo.Dictionary.join(
            children or {},
            {
                SizeConstraint = React.createElement(
                    "UISizeConstraint",
                    {
                        MinSize = a1.minHeightBinding:map(function(a1) -- Line: 113; types: a1: number?
                            return Vector2.new(0, if not a1 then 0 else if not (a1 > 0) then 0 else a1)
                        end),
                    }
                ),
            }
        )
    end

    local createElement_3 = React.createElement
    v1 = {}
    v1.ref = if innerWrapperSize == nil then
        v4
    else
        if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else u32
    v1.AnchorPoint = anchorPoint
    v1.Position = position
    v1.Size = size
    v1.LayoutOrder = layoutOrder or a1.index
    v1.ZIndex = zIndex
    v1.BackgroundTransparency = 1
    v1.AutomaticSize = automaticSize
    local AbsoluteSize = React.Change.AbsoluteSize
    v1[AbsoluteSize] = if not a1.onItemSizeChanged then nil else v3
    local Tag = React.Tag

    if FFlagSduiOptionSelectorAnchorTag or FFlagLuaAppSduiSearchResultsVideoPreview then
        v2 = combineReactTags(a1.tag, if not a1.testId then nil else ("data-testid=%*"):format(a1.testId))
    else
        v2 = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    end

    v1[Tag] = v2

    return createElement_3("Frame", v1, children)
end)