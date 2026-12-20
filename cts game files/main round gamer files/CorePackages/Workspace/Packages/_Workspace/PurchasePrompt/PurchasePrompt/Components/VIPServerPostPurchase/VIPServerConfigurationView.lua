-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.VIPServerPostPurchase.VIPServerConfigurationView
-- Decompile time: 22.93 ms

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local React = require(Parent.React)
local getFirstFocusableDescendant = require(Parent.FocusNavigationUtils).getFirstFocusableDescendant
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Avatar = Foundation.Avatar
local Icon = Foundation.Icon
local Button = Foundation.Button
local TextInput = Foundation.TextInput
local SearchInput = Foundation.SearchInput
local Toggle = Foundation.Toggle
local Chip = Foundation.Chip
local Menu = Foundation.Menu
local ScrollView = Foundation.ScrollView
local useTokens = Foundation.Hooks.useTokens
local Sheet = Foundation.Sheet
local AvatarSize = Foundation.Enums.AvatarSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputFocusBehavior = Foundation.Enums.InputFocusBehavior
local InputSize = Foundation.Enums.InputSize
local u44 = {0.5, 0.9}

local function renderPlayerRow(a1, a2, a3)
    -- Line: 79
    -- upvalues: React (val), View (val), Avatar (val), AvatarSize (val), Text (val), Button (val), IconName (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table, a2: table, a3: number
    local createElement = React.createElement
    local v1 = {
        Avatar = React.createElement(
            Avatar,
            {LayoutOrder = 1, userId = a2.userId, size = AvatarSize.Small}
        ),
        Name = React.createElement(
            Text,
            {
                tag = "fill auto-xy text-body-medium text-align-x-left text-truncate-end content-default",
                LayoutOrder = 2,
                Text = a2.displayName,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v2 = {
        LayoutOrder = 3,
        testId = ("--purchase-prompt-button-add-player-%*"):format(a2.userId),
        text = a1.locales.add,
    }
    local Check = if not a2.isAdded then IconName.PlusLarge else IconName.Check
    v2.icon = Check
    local SoftEmphasis = if not a2.isAdded then
        ButtonVariant.Standard
    else
        ButtonVariant.SoftEmphasis
    v2.variant = SoftEmphasis
    v2.size = InputSize.Small
    v2.onActivated = a2.onToggleAdded
    v1.AddButton = createElement_4(Button, v2)

    return createElement(
        View,
        {tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = a3},
        v1
    )
end

local function renderPlayerList(a1)
    -- Line: 106
    -- upvalues: renderPlayerRow (val), React (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in a1.players do
        v1 = ("Player%*"):format(j.userId)
        v2[v1] = (renderPlayerRow(a1, j, i))
    end

    if #a1.players == 0 then
        v2.Empty = React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium text-align-x-left content-muted",
                Text = a1.locales.noOne,
            }
        )
    end

    v2.MaxHeight = React.createElement(
        "UISizeConstraint",
        {MaxSize = Vector2.new((1 / 0), 180)}
    )

    return v2
end

local function renderAddedPlayerChips(a1)
    -- Line: 126
    -- upvalues: React (val), Chip (val), IconName (val), View (val)
    -- types: a1: table
    local v1

    if #a1.addedPlayers == 0 then
        return nil
    end

    local v2 = {}

    for i, j in a1.addedPlayers do
        v1 = ("Added%*"):format(j.userId)
        v2[v1] = (React.createElement(
            Chip,
            {
                testId = ("--purchase-prompt-chip-added-player-%*"):format(j.userId),
                text = j.displayName,
                leading = {type = "AvatarGroup", props = {avatars = {j.userId}}},
                trailing = IconName.X,
                onActivated = j.onRemove,
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "row wrap gap-small size-full-0 auto-y", LayoutOrder = 3},
        v2
    )
end

local function PeopleSearch(a1)
    -- Line: 152
    -- upvalues: React (val), getFirstFocusableDescendant (val), View (val), SearchInput (val), Menu (val)
    -- types: a1: table
    local viewProps = a1.viewProps
    local u5 = React.useRef(nil)
    local v1, u10 = React.useState(0)
    local u14, u15 = React.useState(nil)
    local searchResults = viewProps.searchResults
    local v2 = {searchResults}
    local v3 = React.useMemo(
        function() -- Line: 160; upvalues: searchResults (val), u15 (val)
            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in searchResults, v2, v3 do
                table.insert(
                    v1,
                    {
                        id = j.userId,
                        text = j.displayName,
                        leading = {type = "Avatar", userId = j.userId},
                        ref = if i ~= 1 then nil else u15,
                    }
                )
            end

            return v1
        end,
        v2
    )
    local v4 = {searchResults}
    local v5 = React.useCallback(
        function(a1) -- Line: 176; upvalues: searchResults (val)
            for i, j in searchResults do
                if j.userId == a1 then
                    j.onSelected()
                    return
                end
            end
        end,
        v4
    )
    v2 = React.useCallback(
        function(a1) -- Line: 185; upvalues: u10 (val); types: a1: userdata
            u10(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v6 = {u14}

    React.useEffect(
        function() -- Line: 193; upvalues: u5 (val), getFirstFocusableDescendant (upval), u14 (val)
            local u6 = if not u5.current then nil else getFirstFocusableDescendant(u5.current)
            local u7 = u14

            if u6 ~= nil and u7 ~= nil then
                u6.NextSelectionDown = u7
                u7.NextSelectionUp = u6

                return function() -- Line: 201; upvalues: u6 (val), u7 (val)
                    u6.NextSelectionDown = nil
                    u7.NextSelectionUp = nil
                end
            end

            return nil
        end,
        v6
    )

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            ref = u5,
            onAbsoluteSizeChanged = v2,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Search = React.createElement(
                SearchInput,
                {
                    testId = "--purchase-prompt-searchinput-people",
                    text = viewProps.searchText,
                    placeholder = viewProps.locales.searchPeople,
                    onChanged = viewProps.onSearchTextChanged,
                    width = UDim.new(1, 0),
                }
            ),
            Results = React.createElement(
                Menu,
                {
                    testId = "--purchase-prompt-menu-search-results",
                    maxHeight = 240,
                    isOpen = viewProps.isSearchMenuOpen,
                    items = v3,
                    anchorRef = u5,
                    width = UDim.new(0, v1),
                    onPressedOutside = viewProps.onSearchMenuDismissed,
                    onActivated = v5,
                }
            ),
        }
    )
end

local function renderPrivateServerLink(a1)
    -- Line: 233
    -- upvalues: React (val), View (val), Text (val), Button (val), ButtonVariant (val), InputSize (val)
    -- upvalues: TextInput (val), InputFocusBehavior (val), IconName (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local createElement_2 = React.createElement
    local v2 = {
        Text = React.createElement(
            View,
            {tag = "col fill gap-xsmall auto-y", LayoutOrder = 1},
            {
                Heading = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-title-large content-emphasis",
                        LayoutOrder = 1,
                        Text = a1.locales.privateServerLink,
                    }
                ),
                Description = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small content-muted",
                        LayoutOrder = 2,
                        Text = a1.locales.anyoneWithThisLinkCanJoin,
                    }
                ),
            }
        ),
        Generate = if a1.link ~= nil then
            nil
        else
            React.createElement(
                Button,
                {
                    testId = "--purchase-prompt-button-generate-link",
                    LayoutOrder = 2,
                    text = a1.locales.generate,
                    variant = ButtonVariant.Standard,
                    size = InputSize.Small,
                    isLoading = a1.isGeneratingLink,
                    onActivated = a1.onGenerateLink,
                }
            ),
    }
    v1.Header = createElement_2(
        View,
        {tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = 1},
        v2
    )
    local createElement_7 = React.createElement
    local v3 = {
        testId = "--purchase-prompt-textinput-link",
        label = "",
        LayoutOrder = 2,
        text = a1.linkText,
        placeholder = a1.locales.generateLinkPlaceholder,
        onChanged = a1.onLinkTextChanged,
    }
    v3.isDisabled = a1.link == nil
    v3.focusBehavior = InputFocusBehavior.Highlight

    if not a1.link then
        v2 = nil
    else
        v2 = {}
        local Check = if not a1.isLinkCopied then IconName.TwoStackedSquares else IconName.Check
        v2.name = Check
        v2.onActivated = a1.onCopyLink
    end

    v3.iconTrailing = v2
    v3.width = UDim.new(1, 0)
    v1.Field = createElement_7(TextInput, v3)

    return createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 4},
        v1
    )
end

return function(a1)
    -- Line: 289
    -- upvalues: useTokens (val), React (val), Sheet (val), u44 (val), Text (val), View (val), Icon (val)
    -- upvalues: IconName (val), IconSize (val), TextInput (val), PeopleSearch (val), renderAddedPlayerChips (val)
    -- upvalues: ScrollView (val), renderPlayerList (val), Toggle (val), renderPrivateServerLink (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            testId = "VIPServerConfigurationView",
            onClose = a1.onDismiss,
            snapPoints = u44,
            defaultSnapPointIndex = #u44,
            ref = a1.focusRootRef,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {},
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                            Text = a1.locales.title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-large size-full-0 auto-y"},
                        {
                            Purchased = React.createElement(
                                View,
                                {
                                    tag = "row align-y-center gap-small size-full-0 auto-y",
                                    LayoutOrder = 0,
                                },
                                {
                                    Icon = React.createElement(
                                        Icon,
                                        {
                                            LayoutOrder = 1,
                                            name = IconName.CircleCheck,
                                            size = IconSize.Small,
                                        }
                                    ),
                                    Text = React.createElement(
                                        Text,
                                        {
                                            testId = "--purchase-prompt-text-purchased",
                                            tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
                                            LayoutOrder = 2,
                                            Text = a1.locales.purchased,
                                        }
                                    ),
                                }
                            ),
                            ServerName = React.createElement(
                                TextInput,
                                {
                                    testId = "--purchase-prompt-textinput-server-name",
                                    LayoutOrder = 1,
                                    label = a1.locales.serverName,
                                    text = a1.serverName,
                                    onChanged = a1.onServerNameChanged,
                                    width = UDim.new(1, 0),
                                }
                            ),
                            WhoCanJoin = React.createElement(
                                View,
                                {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2},
                                {
                                    Heading = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-title-large content-emphasis",
                                            LayoutOrder = 1,
                                            Text = a1.locales.whoCanJoin,
                                        }
                                    ),
                                    Search = React.createElement(
                                        PeopleSearch,
                                        {LayoutOrder = 2, viewProps = a1}
                                    ),
                                    AddedPlayers = renderAddedPlayerChips(a1),
                                    InThisServer = React.createElement(
                                        Text,
                                        {
                                            tag = "auto-xy text-title-small content-default",
                                            LayoutOrder = 4,
                                            Text = a1.locales.inThisServer,
                                        }
                                    ),
                                    PlayerList = React.createElement(
                                        ScrollView,
                                        {
                                            LayoutOrder = 5,
                                            Size = UDim2.fromScale(1, 0),
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                            layout = {
                                                FillDirection = Enum.FillDirection.Vertical,
                                                Padding = UDim.new(0, (useTokens()).Gap.Small),
                                            },
                                            scroll = {
                                                ScrollingDirection = Enum.ScrollingDirection.Y,
                                                AutomaticSize = Enum.AutomaticSize.Y,
                                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                                CanvasSize = UDim2.fromScale(0, 0),
                                            },
                                        },
                                        (renderPlayerList(a1))
                                    ),
                                }
                            ),
                            FriendsAllowed = React.createElement(
                                View,
                                {
                                    tag = "row align-y-center gap-medium size-full-0 auto-y",
                                    LayoutOrder = 3,
                                },
                                {
                                    Text = React.createElement(
                                        View,
                                        {tag = "col fill gap-xxsmall auto-y", LayoutOrder = 1},
                                        {
                                            Label = React.createElement(
                                                Text,
                                                {tag = "auto-xy text-body-medium content-emphasis", LayoutOrder = 1, Text = a1.locales.friendsAllowed}
                                            ),
                                            Description = React.createElement(
                                                Text,
                                                {tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", LayoutOrder = 2, Text = a1.locales.friendsAllowedDescription}
                                            ),
                                        }
                                    ),
                                    Toggle = React.createElement(
                                        Toggle,
                                        {
                                            testId = "--purchase-prompt-toggle-friends-allowed",
                                            label = "",
                                            LayoutOrder = 2,
                                            isChecked = a1.friendsAllowed,
                                            onActivated = a1.onFriendsAllowedChanged,
                                        }
                                    ),
                                }
                            ),
                            PrivateServerLink = renderPrivateServerLink(a1),
                            Error = if not a1.hasError then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        testId = "--purchase-prompt-text-error",
                                        tag = "auto-xy text-body-medium content-system-alert",
                                        LayoutOrder = 5,
                                        Text = a1.locales.somethingWentWrong,
                                    }
                                ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 3},
                {
                    Continue = React.createElement(
                        Button,
                        {
                            testId = "--purchase-prompt-button-continue",
                            text = a1.locales.continue,
                            variant = ButtonVariant.Emphasis,
                            fillBehavior = FillBehavior.Fill,
                            onActivated = a1.onSave,
                            isLoading = a1.isSaving,
                        }
                    ),
                }
            ),
        }
    )
end