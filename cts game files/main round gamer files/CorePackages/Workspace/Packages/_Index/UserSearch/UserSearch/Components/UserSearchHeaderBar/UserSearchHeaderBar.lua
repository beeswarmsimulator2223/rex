-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchHeaderBar.UserSearchHeaderBar
-- Decompile time: 7.95 ms

local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local AppHeaderBar = require(Parent.AppHeaderBar)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UserSearchHeaderInput = require(script.Parent.UserSearchHeaderInput)
local FFlagUserSearchGoBackOnCancel = (require(Parent.SharedFlags)).FFlagUserSearchGoBackOnCancel

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), React (val), FFlagUserSearchGoBackOnCancel (val), AppHeaderBar (val)
    -- upvalues: UserSearchHeaderInput (val), IconButton (val), Images (val), HeaderBar (val)
    -- types: a1: table
    local searchKeyword = a1.searchKeyword
    local onSubmitSearch = a1.onSubmitSearch
    local onBackClick = a1.onBackClick
    local focusOnSearchInput = a1.focusOnSearchInput
    local headerHeight = a1.headerHeight
    local u8 = useLocalization({
        titleText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization",
        placeholderText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization",
        cancelText = "Feature.Chat.Action.Cancel",
    })
    local u12, u13 = React.useState(true)
    local u17, u18 = React.useState(focusOnSearchInput)
    local u22, u23 = React.useState(searchKeyword)
    local u28 = React.useCallback(
        function() -- Line: 45; upvalues: u13 (val), u18 (val)
            u13(true)
            u18(true)
        end,
        {}
    )
    local v1 = {if not FFlagUserSearchGoBackOnCancel then nil else onBackClick}
    local u40 = React.useCallback(
        function()
            -- Line: 50
            -- upvalues: FFlagUserSearchGoBackOnCancel (upval), u23 (val), onBackClick (val), u13 (val)
            if FFlagUserSearchGoBackOnCancel then
                u23("")
                onBackClick()

                return
            end

            u13(false)
            u23("")
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, headerHeight)},
        {
            headerBar = React.createElement(
                HeaderBar,
                {
                    isSecondary = true,
                    title = u8.titleText,
                    renderLeft = React.useMemo(
                        function() -- Line: 60; upvalues: u12 (val), AppHeaderBar (upval), onBackClick (val)
                            if u12 then
                                return function() -- Line: 62
                                end
                            end

                            return AppHeaderBar.makeBackButton(function() -- Line: 64; upvalues: onBackClick (upval)
                                onBackClick()
                            end)
                        end,
                        {u12, onBackClick}
                    ),
                    renderCenter = React.useCallback(
                        function()
                            -- Line: 70
                            -- upvalues: u12 (val), React (upval), UserSearchHeaderInput (upval), u22 (val), u8 (val)
                            -- upvalues: u17 (val), onSubmitSearch (val), u40 (val)
                            if not u12 then
                                return nil
                            end

                            return React.createElement(
                                UserSearchHeaderInput,
                                {
                                    initialInputText = u22,
                                    searchPlaceholderText = u8.placeholderText,
                                    cancelText = u8.cancelText,
                                    captureFocusOnMount = u17,
                                    onSubmit = onSubmitSearch,
                                    onCancel = u40,
                                }
                            )
                        end,
                        {
                            u12,
                            searchKeyword,
                            u17,
                            onSubmitSearch,
                            u40,
                            u8.placeholderText,
                            u8.cancelText,
                        }
                    ),
                    renderRight = React.useCallback(
                        function()
                            -- Line: 94
                            -- upvalues: u12 (val), React (upval), IconButton (upval), Images (upval), u28 (val)
                            if u12 then
                                return nil
                            end

                            return React.createElement(
                                IconButton,
                                {
                                    size = UDim2.fromOffset(0, 0),
                                    icon = Images["icons/common/search"],
                                    onActivated = u28,
                                }
                            )
                        end,
                        {u12, u28}
                    ),
                    shouldHideSecondaryLeftItem = u12,
                    barHeight = headerHeight,
                    paddingTop = UDim.new(0, 0),
                    paddingBottom = UDim.new(0, 0),
                }
            ),
        }
    )
end