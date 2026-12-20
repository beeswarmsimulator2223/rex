-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.PeoplePagePlaceholder
-- Decompile time: 9.84 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useDeviceOrientation = (require(Parent.RobloxAppHooks)).useDeviceOrientation
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local Constants = require(PeopleReactView.Constants)
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)
local useCardWidth = require(PeopleReactView.Hooks.useCardWidth)
local usePeopleWindowWidth = require(PeopleReactView.Hooks.usePeopleWindowWidth)
local getPersonCardHeight = require(PeopleReactView.Utils.getPersonCardHeight)
local getPersonRowPlaceholderTag = require(PeopleReactView.Utils.getPersonRowPlaceholderTag)
local isPeoplePageCompact = require(PeopleReactView.Utils.isPeoplePageCompact)
local resolveMinimumCardWidth = require(PeopleReactView.Utils.resolveMinimumCardWidth)
local u61 = Constants.PEOPLEPAGE.PEOPLE_CARDS.MAX_CARD_COLUMNS
    * Constants.PEOPLEPAGE.PEOPLE_CARDS.PLACEHOLDER_CARD_ROW_COUNT
local PLACEHOLDER_ROW_COUNT = Constants.PEOPLEPAGE.PERSON_ROW.PLACEHOLDER_ROW_COUNT

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), useDeviceOrientation (val), RobloxAppEnums (val), usePeopleWindowWidth (val)
    -- upvalues: FFlagPeopleListButtonOverflow (val), isPeoplePageCompact (val), useScaledValue (val), Constants (val)
    -- upvalues: resolveMinimumCardWidth (val), useCardWidth (val), React (val), getPersonCardHeight (val), View (val)
    -- upvalues: u61 (val), getPersonRowPlaceholderTag (val), PLACEHOLDER_ROW_COUNT (val)
    -- types: a1: table
    local v1, v2, v3
    local u2 = useTokens()
    local Medium = u2.Gap.Medium
    local v4 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
    local v5, v6 = usePeopleWindowWidth()
    local v7 = v4 or FFlagPeopleListButtonOverflow and isPeoplePageCompact(v5)
    local u37 = resolveMinimumCardWidth(a1.minimumCardWidth, useScaledValue(Constants.PEOPLEPAGE.PEOPLE_CARDS.MINIMUM_CARD_WIDTH), u2.Config.UI.Scale)
    local u39, u40 = useCardWidth()
    local v8 = {u39, u2}
    local v9 = React.useMemo(
        function() -- Line: 52; upvalues: u39 (val), getPersonCardHeight (upval), u2 (val)
            return u39:map(function(a1)
                -- Line: 53
                -- upvalues: getPersonCardHeight (upval), u2 (upval)
                -- types: a1: number
                return UDim2.fromOffset(a1, getPersonCardHeight(a1, u2))
            end)
        end,
        v8
    )
    local v10 = {u40, u37, Medium}
    local v11 = React.useCallback(
        function(a1) -- Line: 58; upvalues: u40 (val), u37 (val), Medium (val); types: a1: userdata
            u40(u37, a1.AbsoluteSize.X, Medium)
        end,
        v10
    )
    v8 = false

    if a1.peoplePageLayout ~= nil then
        v8 = a1.peoplePageLayout == Enum.PeoplePageLayout.Card
    end

    v10 = a1.peoplePageLayout ~= nil
    local v12 = {}

    for i = 1, 2 do
        v3 = "CoreButton" .. i
        v12[v3] = (React.createElement(
            View,
            {
                tag = "flex-x-fill grow size-0-1200 radius-medium bg-surface-200",
                testId = "peoplePagePlaceholderCoreButton",
                LayoutOrder = i,
            }
        ))
    end

    local v13 = {}
    local createElement_2 = React.createElement
    v3 = {
        tag = "radius-small bg-surface-100",
        LayoutOrder = 1,
        Size = UDim2.fromOffset(u2.Size.Size_1400 * 2, u2.Size.Size_350),
    }
    v13.Title = createElement_2(View, v3)

    if v10 then
        v13.LayoutToggle = React.createElement(
            View,
            {
                tag = "row gap-xxsmall auto-xy padding-xsmall radius-medium bg-shift-100",
                LayoutOrder = 2,
                testId = "peoplePagePlaceholderLayoutToggle",
            },
            {
                Card = React.createElement(
                    View,
                    {
                        tag = "size-1000-1000 radius-medium",
                        LayoutOrder = 1,
                        testId = "peoplePagePlaceholderLayoutToggleCard",
                    }
                ),
                List = React.createElement(
                    View,
                    {
                        tag = "size-1000-1000 radius-medium",
                        LayoutOrder = 2,
                        testId = "peoplePagePlaceholderLayoutToggleList",
                    }
                ),
            }
        )
    end

    if not v8 then
        local v14
        v2 = {}
        v3 = getPersonRowPlaceholderTag(v7)

        for j = 1, PLACEHOLDER_ROW_COUNT do
            v14 = "Row" .. j
            v2[v14] = (React.createElement(
                View,
                {testId = "peoplePagePlaceholderRow", tag = v3, LayoutOrder = j}
            ))
        end

        v1 = React.createElement(
            View,
            {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2},
            v2
        )
    else
        local v15
        v2 = {}

        for k = 1, u61 do
            v15 = "Card" .. k
            v2[v15] = (React.createElement(
                View,
                {
                    tag = "radius-medium bg-surface-100",
                    testId = "peoplePagePlaceholderCard",
                    Size = v9,
                    LayoutOrder = k,
                }
            ))
        end

        v1 = React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 2,
                layout = {
                    Wraps = true,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, Medium),
                },
                onAbsoluteSizeChanged = v11,
            },
            v2
        )
    end

    return React.createElement(
        View,
        {
            testId = "peoplePagePlaceholder",
            tag = {["col size-full-0 auto-y padding-bottom-small"] = true, ["padding-x-medium"] = not v4},
            ref = if not FFlagPeopleListButtonOverflow then nil else v6,
        },
        {
            Header = React.createElement(
                View,
                {tag = "col gap-large size-full-0 auto-y padding-bottom-large", LayoutOrder = 1},
                {
                    CoreButtons = React.createElement(
                        View,
                        {tag = "row gap-large size-full-0 auto-y", LayoutOrder = 1},
                        v12
                    ),
                    TitleRow = React.createElement(
                        View,
                        {tag = "row flex-x-between align-y-center size-full-0 auto-y", LayoutOrder = 2},
                        v13
                    ),
                }
            ),
            People = v1,
        }
    )
end)