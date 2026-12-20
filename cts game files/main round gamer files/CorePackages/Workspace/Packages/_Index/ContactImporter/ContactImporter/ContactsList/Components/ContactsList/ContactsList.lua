-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsList.ContactsList
-- Decompile time: 23.28 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local Parent = ContactImporter.Parent
local dependencies = require(ContactImporter.dependencies)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Roact = dependencies.Roact
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local useLocalization = dependencies.useLocalization
local useStyle = dependencies.useStyle
local FullPageModal = UIBlox.App.Dialog.Modal.FullPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local SectionList = dependencies.SectionList
local TextKeys = require(ContactImporter.Common.TextKeys)
local ContactsListEntry = require(ContactImporter.ContactsList.Components.ContactsListEntry)
local ContactsListInviteEntry = require(ContactImporter.ContactsList.Components.ContactsListInviteEntry)
local ContactsEmptyList = require(ContactImporter.ContactsList.Components.ContactsEmptyList)
local ContactsUploadErrorModal = require(ContactImporter.ContactsList.Components.ContactsUploadErrorModal)
local ContactsGlimmer = require(ContactImporter.ContactsList.Components.ContactsGlimmer)
local ContactsSyncWarningMessage = require(ContactImporter.ContactsList.Components.ContactsSyncWarningMessage)
local EventNames = require(ContactImporter.Analytics).EventNames

require(ContactImporter.Common.LocalTypes)

local ContactsListSearchBar = require(ContactImporter.ContactsList.Components.ContactsListSearchBar)
local Dash = dependencies.Dash
local Foundation = require(Parent.Foundation)
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local ContactImportButtonsIXP = require(ContactImporter.Flags.ContactImportButtonsIXP)
local u121 = game:DefineFastFlag("ContactImportButtonsExperimentEnabled", false)
local IXPService = game:GetService("IXPService")
local uprankContactsWithEmoji = require(ContactImporter.Utils).uprankContactsWithEmoji
local FFlagContactsListEmojiSorting = require(ContactImporter.Flags.FFlagContactsListEmojiSorting)
local u140 = game:DefineFastFlag("ContactsListEmojiSortingIxpEnabled", false)
local u146 = game:DefineFastString("ContactsListEmojiSortingIxpLayer", "Social.ContactListEmojiSorting")
local FFlagQRCodeCopyUpdates = require(Parent.SharedFlags).FFlagQRCodeCopyUpdates
local FStringCanAccessTrustedContactsAmpFeature = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpFeature
local FStringIsUserInTcEligibleCountryAmpFeature = require(Parent.SharedFlags).FStringIsUserInTcEligibleCountryAmpFeature
local FFlagTCPolicyCheckRedirect = require(Parent.SharedFlags).FFlagTCPolicyCheckRedirect
local FStringCanAccessTrustedContactsAmpNameSpace = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpNameSpace
local AmpApiProvider = require(Parent.AmpUpsell).AmpApiProvider
local AmpEnums = (require(Parent.AmpUpsell)).AmpEnums
local UserInputService = dependencies.UserInputService

return function(a1)
    -- Line: 96
    -- upvalues: useAppPolicy (val), useStyle (val), useDispatch (val), useLocalization (val), TextKeys (val)
    -- upvalues: u121 (val), ContactImportButtonsIXP (val), Dash (val), EventNames (val), React (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: FFlagContactsListEmojiSorting (val), uprankContactsWithEmoji (val), u140 (val), IXPService (val)
    -- upvalues: u146 (val), FFlagQRCodeCopyUpdates (val), FFlagTCPolicyCheckRedirect (val)
    -- upvalues: FStringIsUserInTcEligibleCountryAmpFeature (val), FStringCanAccessTrustedContactsAmpFeature (val)
    -- upvalues: AmpApiProvider (val), FStringCanAccessTrustedContactsAmpNameSpace (val), AmpEnums (val), Roact (val)
    -- upvalues: ContactsListEntry (val), ContactsListInviteEntry (val), StyledTextLabel (val), ButtonType (val)
    -- upvalues: UserInputService (val), ContactsSyncWarningMessage (val), SectionList (val), ContactsEmptyList (val)
    -- upvalues: InputLabel (val), InputLabelSize (val), ContactsListSearchBar (val), ContactsGlimmer (val)
    -- upvalues: ContactsUploadErrorModal (val), FullPageModal (val), HorizontalPageMargin (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = useAppPolicy(function(a1) -- Line: 97
        return a1.getWebViewSupport()
    end)
    local u5 = useStyle()
    local u7 = useDispatch()
    local u26 = useLocalization({
        learnMore = "Feature.Chat.Action.LearnMore",
        fromContactsText = TextKeys.ON_ROBLOX,
        inviteToRobloxText = TextKeys.INVITE_TO_ROBLOX,
        contactsListBlurb = TextKeys.CONTACTS_LIST_DESCRIPTION,
        contactsListTFEducationBlurb = TextKeys.ADD_CONTACTS_AS_TRUSTED_FRIENDS_DESCRIPTION,
        connectWithFriends = TextKeys.CONTACTS_LIST_TITLE,
        closeModal = TextKeys.CLOSE_MODAL,
        goToAddFriends = TextKeys.GO_TO_ADD_FRIENDS,
        searchContacts = TextKeys.SEARCH_CONTACTS,
    })
    local u32 = if not u121 then
        false
    else
        ContactImportButtonsIXP.useIsRemoveCloseButtonExperimentEnabled({isExposureEnabled = true})

    local function u34() -- Line: 124; upvalues: a1 (val), EventNames (upval)
        a1.closeModal(EventNames.CloseContactListButton)
    end

    local function v7() -- Line: 128; upvalues: a1 (val), EventNames (upval)
        a1.closeModal(EventNames.CloseContactListCross)
    end

    local v8 = {u7}
    local v9 = React.useCallback(
        function()
            -- Line: 132
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u7 (val)
            -- upvalues: NavigateDown (upval)
            local v1 = {
                detail = "https://en.help.roblox.com/hc/en-us/articles/37725513985812",
                name = AppPage.GenericWebPage,
                extraProps = {title = ""},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u7(NavigateDown(v1, nil))
        end,
        v8
    )
    local u47, u48 = React.useState("")

    local function v10(a1) -- Line: 149; upvalues: Dash (upval), u47 (val)
        return Dash.filter(
            a1,
            function(a1) -- Line: 150; upvalues: u47 (upval)
                if a1.contactName == nil or not a1.contactName:match("^%s*$") then
                    return string.find(string.lower(a1.contactName or ""), string.lower(u47))
                        ~= nil
                end

                return false
            end
        )
    end

    if not FFlagContactsListEmojiSorting then
        v1 = nil
    else
        local useMemo = React.useMemo
        v3 = {a1.matchedContacts}
        v1 = useMemo(
            function() -- Line: 164; upvalues: uprankContactsWithEmoji (upval), a1 (val)
                return uprankContactsWithEmoji(a1.matchedContacts)
            end,
            v3
        )
    end

    if not FFlagContactsListEmojiSorting then
        v2 = nil
    else
        local useMemo_2 = React.useMemo
        v4 = {a1.deviceContacts}
        v2 = useMemo_2(
            function() -- Line: 169; upvalues: uprankContactsWithEmoji (upval), a1 (val)
                return uprankContactsWithEmoji(a1.deviceContacts)
            end,
            v4
        )
    end

    if not FFlagContactsListEmojiSorting then
        local matchedContacts = a1.matchedContacts
        v3 = Dash.filter(
            matchedContacts,
            function(a1) -- Line: 150; upvalues: u47 (val)
                if a1.contactName == nil or not a1.contactName:match("^%s*$") then
                    return string.find(string.lower(a1.contactName or ""), string.lower(u47))
                        ~= nil
                end

                return false
            end
        )
    else
        v3 = Dash.filter(
            v1,
            function(a1) -- Line: 150; upvalues: u47 (val)
                if a1.contactName == nil or not a1.contactName:match("^%s*$") then
                    return string.find(string.lower(a1.contactName or ""), string.lower(u47))
                        ~= nil
                end

                return false
            end
        )
    end

    if not FFlagContactsListEmojiSorting then
        local deviceContacts = a1.deviceContacts
        v4 = Dash.filter(
            deviceContacts,
            function(a1) -- Line: 150; upvalues: u47 (val)
                if a1.contactName == nil or not a1.contactName:match("^%s*$") then
                    return string.find(string.lower(a1.contactName or ""), string.lower(u47))
                        ~= nil
                end

                return false
            end
        )
    else
        v4 = Dash.filter(
            v2,
            function(a1) -- Line: 150; upvalues: u47 (val)
                if a1.contactName == nil or not a1.contactName:match("^%s*$") then
                    return string.find(string.lower(a1.contactName or ""), string.lower(u47))
                        ~= nil
                end

                return false
            end
        )
    end

    if u140 then
        React.useEffect(
            function() -- Line: 184; upvalues: IXPService (upval), u146 (upval)
                IXPService:LogFlagLinkedUserLayerExposure(u146)
            end,
            {}
        )
    end

    local v11, u115 = React.useState(false)

    if FFlagQRCodeCopyUpdates then
        React.useEffect(function()
            -- Line: 192
            -- upvalues: FFlagTCPolicyCheckRedirect (upval), FStringIsUserInTcEligibleCountryAmpFeature (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpFeature (upval), AmpApiProvider (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (upval), AmpEnums (upval), u115 (val)
            local v1 = if not FFlagTCPolicyCheckRedirect then
                FStringCanAccessTrustedContactsAmpFeature
            else
                FStringIsUserInTcEligibleCountryAmpFeature

            if AmpApiProvider.upsellFeatureAccess(
                v1,
                {},
                FStringCanAccessTrustedContactsAmpNameSpace
            ).access
                == AmpEnums.AccessResponseEnum.Granted then
                u115(true)
            end
        end)
    end

    local v12 = {}
    ;(function(a1, a2, a3) -- Line: 119; upvalues: Dash (upval)
        local v1 = if #a2 == 0 then nil else {{isSectionDivider = true}}
        Dash.append(a1, a2, v1, a3)
    end)(v12, v3, v4)

    local v13 = {}

    if #v3 > 0 then
        table.insert(
            v13,
            {data = v3, title = u26.fromContactsText, sectionNumber = #v13 + 1}
        )
    end

    if #v4 > 0 then
        table.insert(
            v13,
            {data = v4, title = u26.inviteToRobloxText, sectionNumber = #v13 + 1}
        )
    end

    local function v14() -- Line: 222; upvalues: a1 (val)
        return #a1.matchedContacts + #a1.deviceContacts == 0
    end

    local function v15(a1_2) -- Line: 310; upvalues: a1 (val), ButtonType (upval), Dash (upval), u32 (val), u34 (val)
        if a1.isFetching then
            return {
                {
                    buttonType = ButtonType.PrimarySystem,
                    props = {isLoading = true, onActivated = Dash.noop},
                },
            }
        end

        if a1.showAddFriendsButton then
            if #a1.matchedContacts + #a1.deviceContacts == 0 then
                if u32 then
                    return {
                        {
                            buttonType = ButtonType.PrimarySystem,
                            props = {
                                onActivated = a1.onAddFriendsActivated,
                                text = a1_2.goToAddFriends,
                            },
                        },
                    }
                end

                return {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = a1.onAddFriendsActivated,
                            text = a1_2.goToAddFriends,
                        },
                    },
                    {
                        buttonType = ButtonType.Secondary,
                        props = {onActivated = u34, text = a1_2.closeModal},
                    },
                }
            end
        end

        if u32 then
            return {}
        end

        return {
            {
                buttonType = ButtonType.PrimarySystem,
                props = {onActivated = u34, text = a1_2.closeModal},
            },
        }
    end

    local Y = UserInputService.StatusBarSize.Y
    local v16 = ContactsSyncWarningMessage.useIsVisible()
    local v17 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
    }
    v17.contactsSyncWarning = if not v16 then
        nil
    else
        React.createElement(
            ContactsSyncWarningMessage.Component,
            {layoutOrder = -1}
        )
    local v18 = React.createRef()

    local function v19(a1) -- Line: 384; upvalues: u48 (val)
        u48(a1)
    end

    local v20 = if #v12 == 0 then
        Roact.createElement(
            ContactsEmptyList,
            {layoutOrder = 8, errorTextKey = TextKeys.NO_RESULTS}
        )
    else
        Roact.createElement(
            SectionList,
            {
                initialNumToRender = 15,
                ref = v18,
                sections = v13,
                renderSectionHeader = if not (#v3 > 0) then
                    nil
                else
                    function(a1) -- Line: 265; upvalues: Roact (upval), StyledTextLabel (upval), u5 (val)
                        if not a1.section then
                            return Roact.createElement(
                                "Frame",
                                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24)},
                                {
                                    divider = Roact.createElement(
                                        "Frame",
                                        {
                                            BorderSizePixel = 0,
                                            Size = UDim2.new(1, 0, 0, 1),
                                            Position = UDim2.new(0, 0, 0.5, 0),
                                            BackgroundColor3 = u5.Theme.Divider.Color,
                                            BackgroundTransparency = u5.Theme.Divider.Transparency,
                                        }
                                    ),
                                }
                            )
                        end

                        return Roact.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0)},
                            {
                                layout = Roact.createElement(
                                    "UIListLayout",
                                    {
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        FillDirection = Enum.FillDirection.Vertical,
                                    }
                                ),
                                padding = if a1.section.sectionNumber == 1 then
                                    nil
                                else
                                    Roact.createElement(
                                        "Frame",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 1,
                                            Size = UDim2.new(1, 0, 0, 24),
                                        }
                                    ),
                                Roact.createElement(
                                    "Frame",
                                    {
                                        LayoutOrder = 2,
                                        BackgroundTransparency = 1,
                                        Size = UDim2.new(1, 0, 0, 24),
                                    },
                                    {
                                        sectionHeaderTextLabel = Roact.createElement(
                                            StyledTextLabel,
                                            {
                                                fontStyle = u5.Font.Header2,
                                                colorStyle = u5.Theme.TextDefault,
                                                text = a1.section.title or "",
                                            }
                                        ),
                                    }
                                ),
                            }
                        )
                    end,
                renderItem = function(a1_2)
                    -- Line: 226
                    -- upvalues: Roact (upval), u5 (val), ContactsListEntry (upval), u26 (val), a1 (val)
                    -- upvalues: ContactsListInviteEntry (upval)
                    local item = a1_2.item

                    if item.isSectionDivider then
                        return Roact.createElement(
                            "Frame",
                            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24)},
                            {
                                divider = Roact.createElement(
                                    "Frame",
                                    {
                                        BorderSizePixel = 0,
                                        Size = UDim2.new(1, 0, 0, 1),
                                        Position = UDim2.new(0, 0, if not (a1_2.index ~= 1) then 0.5 else 0.5, 0),
                                        BackgroundColor3 = u5.Theme.Divider.Color,
                                        BackgroundTransparency = u5.Theme.Divider.Transparency,
                                    }
                                ),
                            }
                        )
                    end

                    if item.isMatchedContact then
                        return Roact.createElement(
                            ContactsListEntry,
                            {
                                hasDivider = true,
                                contactName = item.contactName,
                                contactId = item.contactId,
                                contextualInfo = u26.fromContactsText,
                                hasSentRequest = item.hasSentRequest,
                                requestFriendship = a1.requestFriendship,
                                openProfilePeekView = a1.openProfilePeekView,
                                headshotThumbnailUrl = item.headshotThumbnailUrl,
                                avatarThumbnailUrl = item.avatarThumbnailUrl,
                            }
                        )
                    end

                    return Roact.createElement(
                        ContactsListInviteEntry,
                        {
                            hasDivider = true,
                            contactName = item.contactName,
                            deviceContactId = item.deviceContactId,
                            phoneNumber = item.phoneNumber,
                            hasSentRequest = item.hasSentRequest,
                        }
                    )
                end,
                CanvasSize = UDim2.new(1, 0, 0, #v12 * 73),
                contentContainerStyle = {BackgroundTransparency = 1, BorderSizePixel = 0},
                style = {
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 0,
                    LayoutOrder = 8,
                    Size = UDim2.new(1, 0, 1, -80 - (if not u32 then 48 else 0) - 36 - 16),
                    ElasticBehavior = Enum.ElasticBehavior.Always,
                },
            }
        )
    local v21 = {}
    local createElement_4 = Roact.createElement
    local v22 = {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Vertical,
    }
    v21.layout = createElement_4("UIListLayout", v22)
    v21.contactsSyncWarning = if not v16 then
        nil
    else
        React.createElement(
            ContactsSyncWarningMessage.Component,
            {layoutOrder = -1}
        )
    v21.spacer1 = if not v16 then
        Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 24)}
        )
    else
        nil

    if not v16 then
        local createElement_6 = Roact.createElement
        v22 = {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 80)}
        local v23 = {
            textLayout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = if not FFlagQRCodeCopyUpdates then
                        Enum.HorizontalAlignment.Center
                    else
                        if not v11 then
                            Enum.HorizontalAlignment.Center
                        else
                            Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_8 = Roact.createElement
        local v24 = {lineHeight = 1, layoutOrder = 1}
        local contactsListTFEducationBlurb = if not FFlagQRCodeCopyUpdates then
            u26.contactsListBlurb
        else
            if not v11 then u26.contactsListBlurb else u26.contactsListTFEducationBlurb
        v24.text = contactsListTFEducationBlurb
        v24.automaticSize = Enum.AutomaticSize.Y
        v24.colorStyle = u5.Theme.TextDefault
        v24.fontStyle = u5.Font.Body
        v24.size = UDim2.new(1, 0, 0, 0)
        v24.maxSize = Vector2.new(0, 80)
        v24.textXAlignment = if not FFlagQRCodeCopyUpdates then
            Enum.TextXAlignment.Center
        else
            if not v11 then Enum.TextXAlignment.Center else Enum.TextXAlignment.Left
        v24.textYAlignment = Enum.TextYAlignment.Center
        v23.descriptionText = createElement_8(StyledTextLabel, v24)
        v23.LearnMoreWebLink = v6
            and React.createElement(
                InputLabel,
                {
                    LayoutOrder = 2,
                    tag = "auto-y size-full-0",
                    RichText = true,
                    Text = ("<u>%*</u>"):format(u26.learnMore),
                    size = InputLabelSize.Large,
                    onActivated = v9,
                }
            )
        v5 = createElement_6("Frame", v22, v23)
    else
        v5 = nil
    end

    v21.descriptionFrame = v5
    v21.spacer2 = if not v16 then
        Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 24)}
        )
    else
        nil
    v21.searchBarContainer = Roact.createElement(
        ContactsListSearchBar,
        {height = 36, layoutOrder = 4, textChangeCallback = v19}
    )
    v21.spacer4 = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 7, Size = UDim2.new(1, 0, 0, 16)}
    )
    v21.contactsList = v20

    if a1.isFetching then
        local v25

        for i, j in {1, 2, 3} do
            v25 = "glimmer" .. j
            v17[v25] = (Roact.createElement(
                ContactsGlimmer,
                {layoutOrder = j}
            ))
        end
    elseif not a1.hasUploadError then
        if not (#a1.matchedContacts + #a1.deviceContacts == 0) then
            v17 = v21
        else
            v17.emptyList = Roact.createElement(ContactsEmptyList)
        end
    elseif #a1.matchedContacts + #a1.deviceContacts == 0 then
        v17.errorModal = Roact.createElement(ContactsUploadErrorModal)
    elseif not (#a1.matchedContacts + #a1.deviceContacts == 0) then
        v17 = v21
    else
        v17.emptyList = Roact.createElement(ContactsEmptyList)
    end

    return Roact.createElement(
        FullPageModal,
        {
            marginSize = 0,
            title = u26.connectWithFriends,
            screenSize = a1.screenSize,
            distanceFromTop = Y,
            onCloseClicked = v7,
            buttonStackProps = {
                buttons = v15(u26),
                buttonHeight = if not u32 then 48 else 0,
                forcedFillDirection = Enum.FillDirection.Vertical,
            },
        },
        {
            hpm = Roact.createElement(
                HorizontalPageMargin,
                {
                    backgroundTransparency = 1,
                    size = UDim2.new(1, 0, 1, 0),
                    position = UDim2.new(0, 0, 0, 0),
                },
                {
                    contentFrame = Roact.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                        v17
                    ),
                    gradientFrame = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 0,
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            Position = UDim2.new(0, 0, 1, if not u32 then -24 else 0),
                            Size = UDim2.new(1, 0, 0, 24),
                            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        },
                        {
                            gradient = Roact.createElement(
                                "UIGradient",
                                {
                                    Rotation = 270,
                                    Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, u5.Theme.BackgroundUIDefault.Color),
                                        (ColorSequenceKeypoint.new(1, u5.Theme.BackgroundUIDefault.Color)),
                                    }),
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0),
                                        (NumberSequenceKeypoint.new(1, 1)),
                                    }),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end