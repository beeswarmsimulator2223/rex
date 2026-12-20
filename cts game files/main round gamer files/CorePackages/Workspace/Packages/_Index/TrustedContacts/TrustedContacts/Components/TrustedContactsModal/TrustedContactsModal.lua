-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Components.TrustedContactsModal.TrustedContactsModal
-- Decompile time: 18.92 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputHandlers = require(Parent.InputHandlers)
local useMostRecentOrDefaultFocusBehavior = (require(Parent.ReactFocusNavigation)).useMostRecentOrDefaultFocusBehavior
local Responsive = require(Parent.Responsive)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local Text = Foundation.Text
local Button = Foundation.Button
local View = Foundation.View
local Sheet = Foundation.Sheet
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local SocialMetadataSection = require(TrustedContacts.Components.SocialMetadataSection)
local u50 = game:DefineFastInt("TCMountMinLoadingTimeMs", 0)
local FFlagTCLearnMoreLink = require(TrustedContacts.Flags.FFlagTCLearnMoreLink)
local FFlagTrustedContactsModalFixFocusNavigation = require(TrustedContacts.Flags.FFlagTrustedContactsModalFixFocusNavigation)
local FFlagTrustedContactsSheetFocusNavigation = require(TrustedContacts.Flags.FFlagTrustedContactsSheetFocusNavigation)

require(script.Parent.useModalButtonActions)

local u68 = {}
u68[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u68[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 56
    -- upvalues: Responsive (val), FFlagTrustedContactsModalFixFocusNavigation (val), React (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), FFlagTrustedContactsSheetFocusNavigation (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u68 (val)
    -- upvalues: useMostRecentOrDefaultFocusBehavior (val), useFocusOnMount (val), u50 (val), Loading (val)
    -- upvalues: IconSize (val), Sheet (val), Text (val), FFlagTCLearnMoreLink (val), View (val)
    -- upvalues: SocialMetadataSection (val), Button (val), ButtonVariant (val), FillBehavior (val), FocusRoot (val)
    -- types: a1: table
    local Actions, createElement_11, u58, v1, v2, v3, v4
    local isVerticallyConstrained = a1.isVerticallyConstrained
    local v5 = Responsive.useOrientation()
    local onCloseModal = a1.onCloseModal

    if not FFlagTrustedContactsModalFixFocusNavigation then
        v3 = nil
    else
        v4 = {onCloseModal}
        v3 = React.useMemo(
            function()
                -- Line: 62
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onCloseModal (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 65; upvalues: onCloseModal (upval)
                        onCloseModal()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v4
        )
    end

    local v6 = FFlagTrustedContactsSheetFocusNavigation and FFlagTrustedContactsModalFixFocusNavigation
    v4 = nil
    local v7 = nil

    if FFlagTrustedContactsSheetFocusNavigation then
        local v8
        v8, v1 = useMostRecentOrDefaultFocusBehavior(
            (useFocusRoot({
                isAutoFocusRoot = true,
                shouldRestoreFocus = false,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u68,
                eventHandlers = v3,
                isFocusable = v6,
            }))
        )
        v4 = v8
        v7 = v1
    end

    local v9 = if not FFlagTrustedContactsModalFixFocusNavigation then
        nil
    else
        useFocusOnMount(if not v6 then nil else v4)
    local u52 = v5 == Responsive.DefaultKey
    v1, u58 = React.useState(u52)
    local u63 = React.useRef(os.clock())
    local v10 = {u52, u58}

    React.useEffect(
        function() -- Line: 98; upvalues: u52 (val), u63 (val), u50 (upval), u58 (val)
            if not u52 then
                local v1 = os.clock() - u63.current
                local v2 = u50 / 1000

                if v1 < v2 then
                    delay(
                        v2 - v1,
                        function() -- Line: 104; upvalues: u58 (upval)
                            u58(false)
                        end
                    )
                    return
                end

                u58(false)
            end
        end,
        v10
    )

    if v1 then
        return React.createElement(
            Loading,
            {
                size = IconSize.Large,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
            }
        )
    end

    local v11 = a1.modalButtonActions and a1.modalButtonActions[1] or nil
    local v12 = a1.modalButtonActions and a1.modalButtonActions[2] or nil
    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v13 = {preferCenterSheet = true, onClose = a1.onCloseModal}
    v13.ref = if not v6 then nil else v7
    local v14 = {
        Header = React.createElement(
            Sheet.Header,
            nil,
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-heading-small text-align-x-left content-default",
                        Text = a1.headerText,
                    }
                ),
            }
        ),
    }
    local createElement_5 = React.createElement
    local Content = Sheet.Content
    local v15 = {}
    local v16 = if not FFlagTCLearnMoreLink then
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-wrap text-align-x-left",
                Text = a1.descriptionText,
            }
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-small size-full-0 auto-y"},
            {
                Text = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "size-full-0 auto-y text-wrap text-align-x-left",
                        Text = a1.descriptionText,
                    }
                ),
                LearnMore = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "size-0 auto-xy text-wrap text-align-x-left",
                        RichText = true,
                        Text = ("<u>%*</u>"):format(a1.learnMoreText),
                        onActivated = a1.onLearnMoreClick,
                    }
                ),
            }
        )
    v15.TextIntro = v16
    v15.Insights = React.createElement(
        SocialMetadataSection,
        {
            layoutOrder = 2,
            userId = a1.userId,
            isVerticallyConstrained = isVerticallyConstrained,
        }
    )
    v14.Content = createElement_5(
        Content,
        {LayoutOrder = 2},
        v15
    )

    if v11 then
        createElement_11 = React.createElement
        Actions = Sheet.Actions
        v15 = {}
        v16 = v11
            and React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    text = v11.text or "",
                    onActivated = v11.onActivated,
                    icon = v11.icon,
                    isLoading = v11.isLoading,
                    variant = ButtonVariant.Emphasis,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    ref = v9,
                    isDisabled = v11.isDisabled,
                }
            )
            or nil
        v15.First = v16
        v16 = v12
            and React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    text = v12.text or "",
                    onActivated = v12.onActivated,
                    icon = v12.icon,
                    isLoading = v12.isLoading,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    isDisabled = v12.isDisabled,
                }
            )
            or nil
        v15.Second = v16
        v2 = createElement_11(Actions, nil, v15)
    elseif not v12 then
        v2 = nil
    else
        createElement_11 = React.createElement
        Actions = Sheet.Actions
        v15 = {}
        v16 = v11
            and React.createElement(
                Button,
                {
                    LayoutOrder = 1,
                    text = v11.text or "",
                    onActivated = v11.onActivated,
                    icon = v11.icon,
                    isLoading = v11.isLoading,
                    variant = ButtonVariant.Emphasis,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    ref = v9,
                    isDisabled = v11.isDisabled,
                }
            )
            or nil
        v15.First = v16
        v16 = v12
            and React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    text = v12.text or "",
                    onActivated = v12.onActivated,
                    icon = v12.icon,
                    isLoading = v12.isLoading,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    isDisabled = v12.isDisabled,
                }
            )
            or nil
        v15.Second = v16
        v2 = createElement_11(Actions, nil, v15)
    end

    v14.Actions = v2
    v10 = createElement_2(Root, v13, v14)

    if v6 then
        return v10
    end

    if FFlagTrustedContactsModalFixFocusNavigation then
        return React.createElement(
            FocusRoot,
            {
                isAutoFocusRoot = true,
                isIsolated = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventHandlers = v3,
            },
            {Modal = v10}
        )
    end

    return v10
end