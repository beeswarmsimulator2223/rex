-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsEducationModal.TrustedContactsEducationModal
-- Decompile time: 12.92 ms

local Parent = script:FindFirstAncestor("TrustedContacts").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local AmpApiProvider = require(Parent.AmpUpsell).AmpApiProvider
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local Analytics = require(script.Parent.Parent.Parent.Analytics)
local useTCAnalytics = Analytics.useTCAnalytics
local EventNames = Analytics.EventNames
local FStringCanAccessTrustedContactsAmpNameSpace = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpNameSpace
local FStringIsVerified18PlusAmpFeature = (require(Parent.SharedFlags)).FStringIsVerified18PlusAmpFeature

local function TextWithIcon(a1)
    -- Line: 35
    -- upvalues: React (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = a1.layoutOrder,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, a1.iconPadding),
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            Icon = React.createElement(
                Icon,
                {LayoutOrder = 1, name = a1.icon, size = IconSize.Small}
            ),
            Text = React.createElement(
                Text,
                {
                    tag = "auto-y grow size-full-0 text-align-x-left text-wrap",
                    LayoutOrder = 2,
                    Text = a1.text,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 62
    -- upvalues: useScreenSize (val), useNavigation (val), useTokens (val), React (val), AccessResponseEnum (val)
    -- upvalues: AmpApiProvider (val), FStringIsVerified18PlusAmpFeature (val)
    -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (val), useTCAnalytics (val), EventNames (val)
    -- upvalues: AppPage (val), useLocalization (val), PartialPageModal (val), ButtonType (val), Skeleton (val)
    -- upvalues: Text (val), TextWithIcon (val)
    -- types: a1: table
    local v1
    local v2 = useScreenSize()
    local u4 = useNavigation()
    local v3 = useTokens()
    local v4, u12 = React.useState(AccessResponseEnum.Pending)

    React.useEffect(
        function()
            -- Line: 68
            -- upvalues: AmpApiProvider (upval), FStringIsVerified18PlusAmpFeature (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (upval), u12 (val)
            u12(
                (AmpApiProvider.upsellFeatureAccess(
                    FStringIsVerified18PlusAmpFeature,
                    {},
                    FStringCanAccessTrustedContactsAmpNameSpace
                )).access
            )
        end,
        {}
    )

    local fireAnalyticsEvent = useTCAnalytics().fireAnalyticsEvent
    React.useEffect(
        function() -- Line: 75; upvalues: fireAnalyticsEvent (val), EventNames (upval)
            fireAnalyticsEvent(EventNames.TCEducationModalSeen)
        end,
        {}
    )

    local v5 = {u4}
    local v6 = React.useCallback(
        function() -- Line: 79; upvalues: fireAnalyticsEvent (val), EventNames (upval), u4 (val)
            fireAnalyticsEvent(EventNames.TCEducationCloseClicked)
            u4.pop()
        end,
        v5
    )
    local v7 = {u4}
    local v8 = React.useCallback(
        function() -- Line: 84; upvalues: fireAnalyticsEvent (val), EventNames (upval), u4 (val)
            fireAnalyticsEvent(EventNames.TCEducationGotItClicked)
            u4.pop()
        end,
        v7
    )
    local v9 = {u4}
    v5 = React.useCallback(
        function() -- Line: 89; upvalues: fireAnalyticsEvent (val), EventNames (upval), u4 (val), AppPage (upval)
            fireAnalyticsEvent(EventNames.TCEducationManageConnectionsClicked)
            u4.navigate(AppPage.CoHubMyConnections)
        end,
        v9
    )
    v7 = useLocalization({
        title = "Feature.Friends.TCEducation.Title",
        textIntro = "Feature.Friends.TFEducation.Modal.TextIntro",
        textIntro18Plus = "Feature.Friends.TFEducation.Modal.TextIntro.EighteenPlus",
        textChatWithoutFilters = "Feature.Friends.TCFeature.ChatWithoutFilters",
        textPartyVoice = "Feature.Friends.TCFeature.PartyVoice",
        textAndMore = "Feature.Friends.TCFeature.AndMore",
        textOutro = "Feature.Friends.TFEducation.Modal.TextOutro",
        textOutro18Plus = "Feature.Friends.TFEducation.Modal.TextOutro.EighteenPlus",
        buttonManage = "Feature.Avatar.Heading.Manage",
        buttonGotIt = "Feature.Friends.Button.GotIt",
    })
    local createElement = React.createElement
    local v10 = {title = v7.title, screenSize = v2, onCloseClicked = v6}
    v10.buttonStackProps = {
        buttons = {
            {
                buttonType = ButtonType.PrimaryContextual,
                props = {onActivated = v8, text = v7.buttonGotIt},
            },
            {
                buttonType = ButtonType.Secondary,
                props = {onActivated = v5, text = v7.buttonManage},
            },
        },
        forcedFillDirection = Enum.FillDirection.Horizontal,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v13 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }
        ),
    }
    local createElement_4 = React.createElement
    local v14 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
    }
    local v15 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, v3.Padding.Large),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v16 = {
        PaddingTop = UDim.new(0, v3.Padding.Medium),
        PaddingBottom = UDim.new(0, v3.Padding.Large),
    }
    v15.OuterPadding = createElement_6("UIPadding", v16)

    if v4 ~= AccessResponseEnum.Pending then
        local createElement_8 = React.createElement
        v16 = {LayoutOrder = 1, tag = "auto-y grow size-full-0 text-align-x-left text-wrap"}
        local textIntro18Plus = if v4 ~= AccessResponseEnum.Granted then
            v7.textIntro
        else
            v7.textIntro18Plus
        v16.Text = textIntro18Plus
        v1 = createElement_8(Text, v16)
    else
        v1 = React.createElement(
            Skeleton,
            {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 30)}
        )
    end

    v15.ConnectTextIntro = v1
    v15.ConnectOptionText1 = React.createElement(
        TextWithIcon,
        {
            layoutOrder = 2,
            icon = "icons/menu/platformChatOff_small",
            text = v7.textChatWithoutFilters,
            iconPadding = v3.Padding.Medium,
        }
    )
    v15.ConnectOptionText2 = React.createElement(
        TextWithIcon,
        {
            layoutOrder = 3,
            icon = "icons/controls/microphone_small",
            text = v7.textPartyVoice,
            iconPadding = v3.Padding.Medium,
        }
    )
    local createElement_11 = React.createElement
    v16 = {
        layoutOrder = 4,
        icon = "icons/actions/edit/add_small",
        text = v7.textAndMore,
        iconPadding = v3.Padding.Medium,
    }
    v15.ConnectOptionText3 = createElement_11(TextWithIcon, v16)

    if v4 ~= AccessResponseEnum.Pending then
        local createElement_13 = React.createElement
        v16 = {LayoutOrder = 5, tag = "auto-y grow size-full-0 text-align-x-left text-wrap"}
        local textOutro18Plus = if v4 ~= AccessResponseEnum.Granted then
            v7.textOutro
        else
            v7.textOutro18Plus
        v16.Text = textOutro18Plus
        v1 = createElement_13(Text, v16)
    else
        v1 = React.createElement(
            Skeleton,
            {LayoutOrder = 5, Size = UDim2.new(1, 0, 0, 60)}
        )
    end

    v15.ConnectTextOutro = v1
    v13.TextContainer = createElement_4("Frame", v14, v15)
    v11.ViewContainer = createElement_2("Frame", v12, v13)

    return createElement(PartialPageModal, v10, v11)
end