-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsListEntry.ContactsListEntry
-- Decompile time: 6.41 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local Parent = ContactImporter.Parent
local dependencies = require(ContactImporter.dependencies)
local Constants = require(ContactImporter.Common.Constants)
local NavigationRodux = require(Parent.NavigationRodux)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local RoactRodux = dependencies.RoactRodux
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local withStyle = UIBlox.Style.withStyle
local LoadableImage = UIBlox.App.Loading.LoadableImage
local getFFlagContactsListEntryUpdatedTruncationFix = require(ContactImporter.Flags.getFFlagContactsListEntryUpdatedTruncationFix)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local v1 = Roact.PureComponent:extend("ContactsListEntry")
v1.defaultProps = {contextualInfo = "", contactName = "", hasDivider = false}

function v1.init(a1) -- Line: 60; upvalues: AppPage (val), Constants (val)
    a1:setState({clicked = false, contactNameOffset = 0})

    function a1.addButtonSizeChanged(a1_2) -- Line: 66; upvalues: a1 (val)
        a1:setState({contactNameOffset = 0 - (a1_2.AbsoluteSize.X + 10)})
    end

    function a1.requestContactFriendship() -- Line: 72; upvalues: a1 (val)
        local props = a1.props
        props.requestFriendship(props.contactId)
    end

    function a1.openProfilePeekView() -- Line: 77; upvalues: a1 (val), AppPage (upval), Constants (upval)
        local props = a1.props
        a1.props.navigateToProfile({
            name = AppPage.ProfilePlatform,
            detail = props.contactId,
            extraProps = {profileType = Constants.CONTACT},
        })
    end
end

function v1.render(a1)
    -- Line: 91
    -- upvalues: withStyle (val), Roact (val), LoadableImage (val), getFFlagContactsListEntryUpdatedTruncationFix (val)
    -- upvalues: StyledTextLabel (val), Button (val), ButtonType (val), Images (val)
    local props = a1.props
    local u3 = not props.hasSentRequest

    return withStyle(function(a1_2)
        -- Line: 95
        -- upvalues: Roact (upval), props (val), a1 (val), LoadableImage (upval)
        -- upvalues: getFFlagContactsListEntryUpdatedTruncationFix (upval), StyledTextLabel (upval), u3 (val)
        -- upvalues: Button (upval), ButtonType (upval), Images (upval)
        local v1
        local createElement = Roact.createElement
        local v2 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Name = props.deviceContactId,
            Size = UDim2.new(1, 0, 0, 72),
            LayoutOrder = a1.props.layoutOrder,
        }
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        local v5 = {
            layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 1),
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v6 = {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(0, 64, 0, 64)}
        local v7 = {}
        local createElement_5 = Roact.createElement
        local v8 = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1}
        v8[Roact.Event.Activated] = a1.openProfilePeekView
        v7[1] = createElement_5(
            "ImageButton",
            v8,
            {
                headshotThumbnailImage = Roact.createElement(
                    LoadableImage,
                    {
                        BackgroundTransparency = 1,
                        useShimmerAnimationWhileLoading = true,
                        showFailedStateWhenLoadingFailed = true,
                        Size = UDim2.new(0, 64, 0, 64),
                        Image = props.headshotThumbnailUrl,
                        onLoaded = function() -- Line: 126
                        end,
                    }
                ),
            }
        )
        v5.headshotThumbnailContainer = createElement_4("Frame", v6, v7)
        v5.headshotPadding = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(0, 12, 1, 0)}
        )
        local createElement_8 = Roact.createElement
        v6 = {Size = UDim2.new(1, -123, 1, 0), Text = "", BackgroundTransparency = 1}
        v6[Roact.Event.Activated] = a1.openProfilePeekView
        v6.LayoutOrder = 3
        v7 = {
            layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local v9 = if not getFFlagContactsListEntryUpdatedTruncationFix() then
            Roact.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    layoutOrder = 1,
                    automaticSize = Enum.AutomaticSize.Y,
                    colorStyle = a1_2.Theme.TextEmphasis,
                    fontStyle = a1_2.Font.Header2,
                    text = props.contactName,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Bottom,
                }
            )
        else
            Roact.createElement(
                StyledTextLabel,
                {
                    lineHeight = 1,
                    fluidSizing = false,
                    richText = false,
                    textWrapped = false,
                    layoutOrder = 1,
                    size = UDim2.new(1, a1.state.contactNameOffset, 0, 20),
                    colorStyle = a1_2.Theme.TextEmphasis,
                    fontStyle = a1_2.Font.Header2,
                    text = props.contactName,
                    textXAlignment = Enum.TextXAlignment.Left,
                    textYAlignment = Enum.TextYAlignment.Bottom,
                    textTruncate = Enum.TextTruncate.AtEnd,
                }
            )
        v7.contactNameLabel = v9
        v5.middleTextGroup = createElement_8("TextButton", v6, v7)

        if not u3 then
            local createElement_13 = Roact.createElement
            v6 = {
                buttonType = ButtonType.Secondary,
                icon = Images["icons/actions/friends/friendpending"],
                size = UDim2.fromOffset(44, 36),
                onActivated = function() -- Line: 196
                end,
                isDisabled = true,
                layoutOrder = 4,
            }
            local AbsoluteSize_2 = Roact.Change.AbsoluteSize
            v6[AbsoluteSize_2] = if not getFFlagContactsListEntryUpdatedTruncationFix() then
                nil
            else
                a1.addButtonSizeChanged
            v1 = createElement_13(Button, v6)
        else
            local createElement_12 = Roact.createElement
            v6 = {
                buttonType = ButtonType.PrimarySystem,
                icon = Images["icons/actions/friends/friendAdd"],
                size = UDim2.fromOffset(44, 36),
                onActivated = a1.requestContactFriendship,
                layoutOrder = 4,
            }
            local AbsoluteSize = Roact.Change.AbsoluteSize
            v6[AbsoluteSize] = if not getFFlagContactsListEntryUpdatedTruncationFix() then
                nil
            else
                a1.addButtonSizeChanged
            v1 = createElement_12(Button, v6)
        end

        v5.requestContactButton = v1
        v3.entryContent = createElement_2("Frame", v4, v5)
        v3.divider = if not props.hasDivider then
            nil
        else
            Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    BackgroundColor3 = a1_2.Theme.Divider.Color,
                    BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                }
            )

        return createElement("Frame", v2, v3)
    end)
end

return RoactRodux.connect(
    nil,
    function(a1) -- Line: 218; upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
        return {
            navigateToProfile = function(a1_2)
                -- Line: 220
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1 (val)
                -- upvalues: NavigateDown (upval)
                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(a1_2))
                    return
                end

                a1(NavigateDown(a1_2))
            end,
        }
    end
)(v1)