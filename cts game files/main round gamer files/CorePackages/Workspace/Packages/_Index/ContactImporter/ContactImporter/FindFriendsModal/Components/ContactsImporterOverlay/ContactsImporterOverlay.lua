-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.FindFriendsModal.Components.ContactsImporterOverlay.ContactsImporterOverlay
-- Decompile time: 5.49 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local t = dependencies.t
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local withStyle = UIBlox.Style.withStyle
local TextKeys = require(Parent.Common.TextKeys)
local Dash = dependencies.Dash
local normalizeFontFace = dependencies.Foundation.Utility.normalizeFontFace
local FFlagFontFaceSocialFriends = dependencies.FFlagFontFaceSocialFriends
local v1 = Roact.PureComponent:extend("ContactsImporterOverlay")
v1.validateProps = t.strictInterface({
    screenSize = t.Vector2,
    onCloseClicked = Dash.isCallable,
    onConnectContacts = Dash.isCallable,
    onLearnMoreClick = Dash.isCallable,
    onAddFriendsActivated = Dash.isCallable,
    isFromAddFriendsPage = t.boolean,
    isFromSignup = t.optional(t.boolean),
})

function v1.render(a1)
    -- Line: 51
    -- upvalues: withLocalization (val), TextKeys (val), withStyle (val), ButtonType (val), Roact (val)
    -- upvalues: PartialPageModal (val), ImageSetLabel (val), Images (val), IconSize (val), StyledTextLabel (val)
    -- upvalues: FFlagFontFaceSocialFriends (val), normalizeFontFace (val)
    return withLocalization({
        connectWithFriends = TextKeys.CONTACTS_LIST_TITLE,
        connectWithFriendsBody = TextKeys.CONNECT_CONTACTS_BODY,
        connectWithFriendsCaption = TextKeys.CONNECT_CONTACTS_CAPTION,
        getStarted = TextKeys.GET_STARTED,
        closeModal = TextKeys.CLOSE_MODAL,
        goToAddFriends = TextKeys.NOT_NOW,
        learnMore = TextKeys.LEARN_MORE,
    })(function(a1_2)
        -- Line: 60
        -- upvalues: withStyle (upval), a1 (val), ButtonType (upval), Roact (upval), PartialPageModal (upval)
        -- upvalues: ImageSetLabel (upval), Images (upval), IconSize (upval), StyledTextLabel (upval)
        -- upvalues: FFlagFontFaceSocialFriends (upval), normalizeFontFace (upval)
        return withStyle(function(a1_3)
            -- Line: 61
            -- upvalues: a1 (upval), ButtonType (upval), a1_2 (val), Roact (upval), PartialPageModal (upval)
            -- upvalues: ImageSetLabel (upval), Images (upval), IconSize (upval), StyledTextLabel (upval)
            -- upvalues: FFlagFontFaceSocialFriends (upval), normalizeFontFace (upval)
            local Theme = a1_3.Theme
            local Font = a1_3.Font
            local props = a1.props
            local v1 = {}

            if props.isFromAddFriendsPage then
                table.insert(
                    v1,
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = props.onCloseClicked, text = a1_2.goToAddFriends},
                    }
                )
            elseif not props.isFromSignup then
                table.insert(
                    v1,
                    {
                        buttonType = ButtonType.Secondary,
                        props = {
                            onActivated = props.onAddFriendsActivated,
                            text = a1_2.goToAddFriends,
                        },
                    }
                )
            else
                table.insert(
                    v1,
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = props.onCloseClicked, text = a1_2.goToAddFriends},
                    }
                )
            end

            table.insert(
                v1,
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {onActivated = props.onConnectContacts, text = a1_2.getStarted},
                }
            )

            local createElement = Roact.createElement
            local v2 = PartialPageModal
            local v3 = {
                title = a1_2.connectWithFriends,
                screenSize = props.screenSize,
                onCloseClicked = props.onCloseClicked,
                buttonStackProps = {
                    buttonHeight = 48,
                    marginBetween = 6,
                    buttons = v1,
                    forcedFillDirection = Enum.FillDirection.Vertical,
                },
            }
            local v4 = {}
            local createElement_2 = Roact.createElement
            local v5 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            }
            local v6 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 12),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 24), PaddingBottom = UDim.new(0, 36)}
                ),
                IconContainer = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromOffset(120, 132)},
                    {
                        Icon = Roact.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                ImageTransparency = Theme.IconEmphasis.Transparency,
                                Image = Images["icons/graphic/connectcontacts_xlarge"],
                                Size = UDim2.fromOffset(IconSize.XLarge, IconSize.XLarge),
                                Position = UDim2.fromScale(0.5, 0.5),
                            }
                        ),
                    }
                ),
                Header = Roact.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 2,
                        text = a1_2.connectWithFriendsBody,
                        fontStyle = Font.Body,
                        colorStyle = Theme.TextEmphasis,
                        size = UDim2.fromScale(1, 0),
                        automaticSize = Enum.AutomaticSize.Y,
                        textTruncate = Enum.TextTruncate.AtEnd,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Top,
                    }
                ),
                Description = Roact.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 3,
                        text = a1_2.connectWithFriendsCaption,
                        fontStyle = Font.CaptionBody,
                        colorStyle = Theme.TextDefault,
                        size = UDim2.fromScale(1, 0),
                        automaticSize = Enum.AutomaticSize.Y,
                        textTruncate = Enum.TextTruncate.AtEnd,
                        textXAlignment = Enum.TextXAlignment.Center,
                        textYAlignment = Enum.TextYAlignment.Top,
                    }
                ),
            }
            local createElement_9 = Roact.createElement
            local v7 = {
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Font = if not FFlagFontFaceSocialFriends then a1_3.Font.CaptionBody.Font else nil,
                FontFace = if not FFlagFontFaceSocialFriends then
                    nil
                else
                    normalizeFontFace(a1_3.Tokens.Typography.BodySmall.Font),
                Size = UDim2.fromScale(1, 0),
                Text = a1_2.learnMore,
                TextColor3 = Theme.TextEmphasis.Color,
                TextSize = Font.CaptionBody.RelativeSize * Font.BaseSize,
                TextTransparency = Theme.TextEmphasis.Transparency,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Top,
                LayoutOrder = 4,
            }
            v7[Roact.Event.Activated] = props.onLearnMoreClick
            v6.LearnMore = createElement_9("TextButton", v7)
            v4.ViewContainer = createElement_2("Frame", v5, v6)

            return createElement(v2, v3, v4)
        end)
    end)
end

return v1