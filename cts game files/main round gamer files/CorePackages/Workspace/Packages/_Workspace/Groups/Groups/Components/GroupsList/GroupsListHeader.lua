-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupsListHeader
-- Decompile time: 4.00 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local AppHeaderBar = require(Parent.AppHeaderBar)
local TextKeys = require(Groups.Common.TextKeys)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow

return function(a1)
    -- Line: 35
    -- upvalues: useGroupsWrapperContext (val), useNavigation (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: FFlagEnableGroupOverviewPane (val), AppHeaderBar (val), View (val), Text (val), Button (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u2 = useGroupsWrapperContext()
    local u4 = useNavigation()
    local v1 = useLocalization({title = TextKeys.HeadingGroups, seeAll = TextKeys.ActionSeeAll})
    local useCallback = React.useCallback
    local v2 = {
        if not FFlagEnableGroupOverviewPane then nil else u2.navigateTo.previousView,
        u4,
    }
    local u26 = useCallback(
        function() -- Line: 44; upvalues: FFlagEnableGroupOverviewPane (upval), u2 (val), u4 (val)
            if FFlagEnableGroupOverviewPane and u2.navigateTo.previousView then
                u2.navigateTo.previousView()
                return
            end

            u4.goBack()
        end,
        v2
    )
    local v3 = {u26}
    local u32 = React.useMemo(
        function() -- Line: 53; upvalues: AppHeaderBar (upval), u26 (val)
            return AppHeaderBar.makeBackButton(u26)
        end,
        v3
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            LeftSection = React.createElement(
                View,
                {tag = "row align-y-center gap-small auto-xy"},
                {
                    BackButton = React.useMemo(
                        function() -- Line: 57; upvalues: u32 (val), React (upval), View (upval)
                            return React.createElement(
                                View,
                                {tag = "align-x-left size-0 auto-xy", LayoutOrder = 1},
                                {button = u32()}
                            )
                        end,
                        {u32}
                    ),
                    Title = React.createElement(
                        Text,
                        {
                            tag = "text-heading-medium text-align-x-left content-default",
                            LayoutOrder = 2,
                            Text = v1.title,
                        }
                    ),
                }
            ),
            SeeAllButton = React.createElement(
                Button,
                {
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--communities-list-button-see-all",
                    text = v1.seeAll,
                    variant = ButtonVariant.Text,
                    size = InputSize.Medium,
                    onActivated = u2.navigateTo.seeAllGroups,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                }
            ),
        }
    )
end