-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiOptionSelectorCollection
-- Decompile time: 3.42 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SduiPlaceholderWrapper = require(Parent.SduiSharedContent).SduiPlaceholderWrapper
local FFlagSduiOptionSelectorFeed = require(Parent.SharedFlags).FFlagSduiOptionSelectorFeed
local useOptionSelectorRow = require(script.Parent.useOptionSelectorRow)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), FFlagSduiOptionSelectorFeed (val), Cryo (val), useOptionSelectorRow (val), React (val)
    -- upvalues: SduiPlaceholderWrapper (val)
    local v1 = useTokens()
    local paddingBetweenOptionSelectorAndCollection = a1.paddingBetweenOptionSelectorAndCollection
        or v1.Size.Size_400
    local v2, v3 = useOptionSelectorRow(
        if not FFlagSduiOptionSelectorFeed then
            a1
        else
            Cryo.Dictionary.join(
                a1,
                {layoutOrder = Cryo.None}
            )
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.fromScale(1, 0),
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, paddingBetweenOptionSelectorAndCollection),
                }
            ),
            OptionSelector = v2,
            Collection = React.createElement(
                SduiPlaceholderWrapper,
                {
                    layoutOrder = 2,
                    mountRealDuringPlaceholder = false,
                    isPlaceholder = v3,
                    transitionDurationSeconds = a1.placeholderTransitionDurationSeconds,
                    real = React.useMemo(
                        function() -- Line: 32; upvalues: a1 (val), React (upval), Cryo (upval)
                            return React.cloneElement(
                                a1.collectionComponent,
                                {
                                    extraLocalProps = Cryo.Dictionary.join(
                                        a1.collectionComponent.props
                                            and a1.collectionComponent.props.extraLocalProps
                                            or {},
                                        {
                                            index = a1.index,
                                            scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
                                            verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                                            selectionOrderBase = a1.selectionOrderBase,
                                            startRow = a1.startRow,
                                            numUpdatesToDelayImpressions = a1.numUpdatesToDelayImpressions,
                                            appCompositionEnabled = a1.appCompositionEnabled,
                                        }
                                    ),
                                }
                            )
                        end,
                        {
                            a1.collectionComponent,
                            a1.index,
                            a1.scrollViewPositionChangedSignal,
                            a1.verticalScrollingFrameRef,
                            a1.selectionOrderBase,
                            a1.startRow,
                            a1.numUpdatesToDelayImpressions,
                            a1.appCompositionEnabled,
                        }
                    ),
                    placeholder = a1.placeholderCollectionComponent,
                }
            ),
        }
    )
end)