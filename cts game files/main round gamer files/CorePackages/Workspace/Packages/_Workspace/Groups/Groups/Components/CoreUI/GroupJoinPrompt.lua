-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.CoreUI.GroupJoinPrompt
-- Decompile time: 44.08 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Enums = require(Parent.ProfilePlatform.Enums)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local UserLib = require(Parent.UserLib)
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants
local VerifiedBadges = require(Parent.VerifiedBadges)
local MouseIconOverrideService = require(Parent.CoreScriptsCommon).MouseIconOverrideService
local useScreenSize = require(Parent.CoreScriptsRoactCommon).useScreenSize
local LoadableImage = UIBlox.App.Loading.LoadableImage
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useLocalization = Localization.Hooks.useLocalization
local useAbbreviatedNumberLocalization = Localization.Hooks.useAbbreviatedNumberLocalization
local Text = Foundation.Text
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens

require(Groups.Common.Types)

local constants = require(Groups.Common.constants)
local u69 = {
    [Enums.DisabledReasons.BannedFromCommunity] = "subTextBannedFromCommunity",
    [Enums.DisabledReasons.CommunityIsClosed] = "subTextGroupClosed",
    [Enums.DisabledReasons.MaxCommunitiesJoined] = "subTextPremiumMaxGroups",
    [Enums.DisabledReasons.AccountCreatedLessThanOneDay] = "subTextRequiresAccountTenureTooltipOneDay",
    [Enums.DisabledReasons.AccountCreatedLessThanThreeDays] = "subTextRequiresAccountTenureTooltipThreeDays",
    [Enums.DisabledReasons.AccountCreatedLessThanOneWeek] = "subTextRequiresAccountTenureTooltipOneWeek",
    [Enums.DisabledReasons.AccountCreatedLessThanOneMonth] = "subTextRequiresAccountTenureTooltipOneMonth",
    [Enums.DisabledReasons.AccountCreatedLessThanThreeMonths] = "subTextRequiresAccountTenureTooltipThreeMonths",
    [Enums.DisabledReasons.InsufficientVerificationLevelHigh] = "subTextInsufficientVerificationLevelHigh",
    [Enums.DisabledReasons.InsufficientVerificationLevelMedium] = "subTextInsufficientVerificationLevelMedium",
    [Enums.DisabledReasons.InsufficientVerificationLevelLow] = "subTextInsufficientVerificationLevelLow",
}

return function(a1)
    -- Line: 61
    -- upvalues: useTokens (val), useScreenSize (val), constants (val), useLocalization (val), React (val)
    -- upvalues: MouseIconOverrideService (val), Enums (val), u69 (val), GetTextSize (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val), View (val), LoadableImage (val), Text (val)
    -- upvalues: Skeleton (val), VerifiedBadges (val), useAbbreviatedNumberLocalization (val), ButtonVariant (val)
    -- upvalues: Dialog (val), DialogSize (val)
    -- types: a1: table
    local u2 = useTokens()
    local enableInputDelayed = if a1.enableInputDelayed == nil then true else a1.enableInputDelayed
    local THUMBNAIL_SIZE_SMALL = if not (useScreenSize().Y
        < constants.SMALL_SCREEN_HEIGHT_THRESHOLD) then
        constants.THUMBNAIL_SIZE
    else
        constants.THUMBNAIL_SIZE_SMALL
    local data = a1.data
    local u19 = data == nil
    local groupName = if not data then nil else data.groupName
    local ownerName = if not data then nil else data.ownerName
    local ownerIsVerified = if not data then false else data.ownerIsVerified
    local membersCount = if not data then 0 else data.membersCount
    local isAlreadyMember = if not data then false else data.isAlreadyMember
    local hasPendingRequest = if not data then false else data.hasPendingRequest
    local isEligible = if not data then false else data.isEligible
    local disabledReason = if not data then nil else data.disabledReason
    local hasSocialModules = if not data then
        true
    else
        if data.hasSocialModules == nil then true else data.hasSocialModules
    local u90 = useLocalization({
        joinGroup = "Feature.Groups.Action.JoinGroup",
        followGroup = "Feature.Groups.Action.Follow",
        notNowButton = "Feature.Groups.Action.NotNow",
        closeButton = "Feature.Groups.Action.Close",
        members = "Feature.Groups.Heading.Members",
        followers = "Feature.Groups.Heading.Followers",
        subTextPendingRequest = "Feature.Groups.Description.JoinGroupPending",
        subTextBannedFromCommunity = "Feature.Groups.Message.BannedFromGroup",
        subTextGroupClosed = "Feature.Groups.Message.GroupClosed",
        subTextPremiumMaxGroups = "Feature.Groups.Description.PremiumMaxGroups",
        subTextRequiresAccountTenureTooltipOneDay = "Feature.Groups.Description.RequiresAccountTenureTooltipOneDay",
        subTextRequiresAccountTenureTooltipThreeDays = "Feature.Groups.Description.RequiresAccountTenureTooltipThreeDays",
        subTextRequiresAccountTenureTooltipOneWeek = "Feature.Groups.Description.RequiresAccountTenureTooltipOneWeek",
        subTextRequiresAccountTenureTooltipOneMonth = "Feature.Groups.Description.RequiresAccountTenureTooltipOneMonth",
        subTextRequiresAccountTenureTooltipThreeMonths = "Feature.Groups.Description.RequiresAccountTenureTooltipThreeMonths",
        subTextInsufficientVerificationLevelHigh = "Feature.Groups.Modal.ContentTextHigh",
        subTextInsufficientVerificationLevelMedium = "Feature.Groups.Modal.ContentTextMedium",
        subTextInsufficientVerificationLevelLow = "Feature.Groups.Modal.ContentTextLow",
        subTextNotEligible = "Feature.Groups.Description.NotEligibleToJoin",
        titleJoin = {"Feature.Groups.Title.Join", groupName = groupName or ""},
        titleFollow = {"Feature.Groups.Title.Follow", groupName = groupName or ""},
        titleAlreadyRequested = {"Feature.Groups.Title.RequestedToJoin", groupName = groupName or ""},
        titleAlreadyMember = {"Feature.Groups.Title.AlreadyMember", groupName = groupName or ""},
        titleAlreadyFollowing = {"Feature.Groups.Title.AlreadyFollowing", groupName = groupName or ""},
        titleUnableToJoin = {"Feature.Groups.Title.UnableToJoin", groupName = groupName or ""},
        ownerBy = {"Feature.Groups.Label.ByOwnerWithFormat", ownerName = ownerName or ""},
    })

    React.useEffect(
        function() -- Line: 124; upvalues: MouseIconOverrideService (upval)
            MouseIconOverrideService.push("GroupJoinPromptOverride", Enum.OverrideMouseIconBehavior.ForceShow)
            return function() -- Line: 127; upvalues: MouseIconOverrideService (upval)
                MouseIconOverrideService.pop("GroupJoinPromptOverride")
            end
        end,
        {}
    )

    local u99 = React.useRef(nil)
    local u103, u104 = React.useState(nil)
    local u108 = React.useRef(nil)
    local u112, u113 = React.useState(nil)
    local v1 = {u103}

    React.useEffect(
        function() -- Line: 138; upvalues: u99 (val), u104 (val), u103 (val)
            local u21 = nil

            if u99.current then
                local current = u99.current

                if 0 < current.AbsoluteSize.X then
                    u104(current.AbsoluteSize.X)
                end

                u21 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 145
                    -- upvalues: current (val), u103 (upval), u104 (upval)
                    if 0 < current.AbsoluteSize.X and current.AbsoluteSize.X ~= u103 then
                        u104(current.AbsoluteSize.X)
                    end
                end)
            end

            return function() -- Line: 151; upvalues: u21 (ref)
                if u21 then
                    u21:Disconnect()

                    u21 = nil
                end
            end
        end,
        v1
    )

    v1 = {u112}
    React.useEffect(
        function() -- Line: 159; upvalues: u108 (val), u113 (val), u112 (val)
            local u21 = nil

            if u108.current then
                local current = u108.current

                if 0 < current.AbsoluteSize.X then
                    u113(current.AbsoluteSize.X)
                end

                u21 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 166
                    -- upvalues: current (val), u112 (upval), u113 (upval)
                    if 0 < current.AbsoluteSize.X and current.AbsoluteSize.X ~= u112 then
                        u113(current.AbsoluteSize.X)
                    end
                end)
            end

            return function() -- Line: 172; upvalues: u21 (ref)
                if u21 then
                    u21:Disconnect()

                    u21 = nil
                end
            end
        end,
        v1
    )

    v1 = {u90, isAlreadyMember, hasPendingRequest, isEligible, disabledReason}
    local u153 = React.useMemo(
        function()
            -- Line: 180
            -- upvalues: hasPendingRequest (val), u90 (val), isAlreadyMember (val), isEligible (val)
            -- upvalues: disabledReason (val), Enums (upval), u69 (upval)
            if hasPendingRequest then
                return u90.subTextPendingRequest
            end

            if not isAlreadyMember and not isEligible and disabledReason then
                local v1 = Enums.DisabledReasons[disabledReason]

                if v1 then
                    local v2 = u69[v1]

                    if v2 then
                        return u90[v2]
                    end
                end

                return u90.subTextNotEligible
            end

            return nil
        end,
        v1
    )
    local v2 = {
        u90,
        groupName,
        isAlreadyMember,
        hasPendingRequest,
        isEligible,
        hasSocialModules,
        u19,
    }
    local u177 = React.useMemo(
        function()
            -- Line: 201
            -- upvalues: u19 (val), hasSocialModules (val), u90 (val), isAlreadyMember (val), hasPendingRequest (val)
            -- upvalues: isEligible (val), groupName (val)
            if u19 then
                return nil
            end

            local titleJoin = if not hasSocialModules then u90.titleFollow else u90.titleJoin

            if isAlreadyMember then
                titleJoin = if not hasSocialModules then
                    u90.titleAlreadyFollowing
                else
                    u90.titleAlreadyMember
            elseif hasPendingRequest then
                titleJoin = u90.titleAlreadyRequested
            elseif not isEligible then
                titleJoin = u90.titleUnableToJoin
            end

            if titleJoin then
                return titleJoin
            end

            return groupName
        end,
        v2
    )
    local Font = u2.Typography.HeadingSmall.Font
    local FontSize = u2.Typography.HeadingSmall.FontSize
    local Font_2 = u2.Typography.BodyMedium.Font
    local FontSize_2 = u2.Typography.BodyMedium.FontSize
    local Medium = u2.Padding.Medium
    local v3 = {u177, u103, Font, FontSize}
    local u213 = React.useMemo(
        function() -- Line: 230; upvalues: u177 (val), u103 (val), GetTextSize (upval), FontSize (val), Font (val)
            if u177 and u177 ~= "" and u103 and u103 > 0 then
                return (GetTextSize(
                    u177,
                    FontSize,
                    Font,
                    Vector2.new(u103, (1 / 0)),
                    {addTemporaryPadding = false}
                ))
            end

            return nil
        end,
        v3
    )
    local v4 = {u153, u112, Font_2, FontSize_2, Medium}
    local u223 = React.useMemo(
        function()
            -- Line: 245
            -- upvalues: u153 (val), u112 (val), Medium (val), GetTextSize (upval), FontSize_2 (val), Font_2 (val)
            if u153 and u112 and u112 > 0 then
                local v1 = u112 - Medium * 2

                if v1 > 0 then
                    return (GetTextSize(
                        u153,
                        FontSize_2,
                        Font_2,
                        Vector2.new(v1, (1 / 0)),
                        {addTemporaryPadding = false}
                    ))
                end
            end

            return nil
        end,
        v4
    )
    local v5 = {u213, u223}
    local u230 = React.useMemo(
        function() -- Line: 263; upvalues: u213 (val), u223 (val)
            local v1 = {}

            if u213 then
                v1.title = u213
            end

            if u223 then
                v1.subText = u223
            end

            return v1
        end,
        v5
    )
    local u253 = if not a1.groupId then
        nil
    else
        getRbxthumbWithTypeSizeAndOptions(tostring(a1.groupId), Constants.RbxthumbTypes.GroupIcon, constants.THUMBNAIL_SIZE)
    local v6 = {u253, u2, THUMBNAIL_SIZE_SMALL}
    v5 = React.useCallback(
        function()
            -- Line: 283
            -- upvalues: u253 (val), React (upval), View (upval), u2 (val), THUMBNAIL_SIZE_SMALL (val)
            -- upvalues: LoadableImage (upval)
            if u253 then
                return (React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y align-x-center", LayoutOrder = 0},
                    {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, u2.Padding.Medium),
                                PaddingBottom = UDim.new(0, u2.Padding.Medium),
                            }
                        ),
                        ImageContainer = React.createElement(
                            View,
                            {
                                Size = UDim2.new(0, THUMBNAIL_SIZE_SMALL, 0, THUMBNAIL_SIZE_SMALL),
                            },
                            {
                                UISizeConstraint = React.createElement(
                                    "UISizeConstraint",
                                    {
                                        MaxSize = Vector2.new(THUMBNAIL_SIZE_SMALL, THUMBNAIL_SIZE_SMALL),
                                    }
                                ),
                                LoadableImage = React.createElement(
                                    LoadableImage,
                                    {
                                        BackgroundTransparency = 1,
                                        useShimmerAnimationWhileLoading = true,
                                        showFailedStateWhenLoadingFailed = true,
                                        Size = UDim2.fromScale(1, 1),
                                        Image = u253,
                                        cornerRadius = UDim.new(0, u2.Radius.Medium),
                                    }
                                ),
                            }
                        ),
                    }
                ))
            end

            return nil
        end,
        v6
    )
    local v7 = {u177, u19, u230, u103, u2, u99, FontSize}
    local v8 = React.useCallback(
        function()
            -- Line: 312
            -- upvalues: React (upval), View (upval), u99 (val), u177 (val), u19 (val), u230 (val), Text (upval)
            -- upvalues: u2 (val), u103 (val), Skeleton (upval), FontSize (val)
            local v1
            local createElement = React.createElement
            local v2 = View
            local v3 = {}

            if not u177 or u177 == "" or u19 or not u230 then
                v1 = if not u177 or u177 == "" then
                    if not u19 then
                        nil
                    else
                        React.createElement(
                            Skeleton,
                            {Size = UDim2.new(1, 0, 0, FontSize)}
                        )
                else
                    if not u19 then
                        React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-align-x-left",
                                TextWrapped = true,
                                Text = u177,
                                fontStyle = u2.Typography.HeadingSmall,
                                textStyle = u2.Color.Content.Emphasis,
                            }
                        )
                    else
                        if not u19 then
                            nil
                        else
                            React.createElement(
                                Skeleton,
                                {Size = UDim2.new(1, 0, 0, FontSize)}
                            )
            elseif u230.title then
                local createElement_2 = React.createElement
                local v4 = {
                    tag = "text-align-x-left",
                    TextWrapped = true,
                    Text = u177,
                    fontStyle = u2.Typography.HeadingSmall,
                    textStyle = u2.Color.Content.Emphasis,
                    Size = UDim2.fromOffset(math.ceil(u230.title.X), (math.ceil(u230.title.Y))),
                    AutomaticSize = Enum.AutomaticSize.None,
                }
                local v5 = {
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MaxSize = Vector2.new(if not u103 then (1 / 0) else u103, (1 / 0))}
                    ),
                }
                v1 = createElement_2(Text, v4, v5)
            else
                v1 = if not u177 or u177 == "" then
                    if not u19 then
                        nil
                    else
                        React.createElement(
                            Skeleton,
                            {Size = UDim2.new(1, 0, 0, FontSize)}
                        )
                else
                    if not u19 then
                        React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-align-x-left",
                                TextWrapped = true,
                                Text = u177,
                                fontStyle = u2.Typography.HeadingSmall,
                                textStyle = u2.Color.Content.Emphasis,
                            }
                        )
                    else
                        if not u19 then
                            nil
                        else
                            React.createElement(
                                Skeleton,
                                {Size = UDim2.new(1, 0, 0, FontSize)}
                            )
            end

            v3.TitleText = v1

            return createElement(
                v2,
                {tag = "col size-full-0 auto-y", LayoutOrder = 1, ref = u99},
                v3
            )
        end,
        v7
    )
    local v9 = {ownerName, ownerIsVerified, u19, u2, u90, FontSize_2}
    v6 = React.useCallback(
        function()
            -- Line: 350
            -- upvalues: ownerName (val), u19 (val), React (upval), View (upval), u2 (val), VerifiedBadges (upval)
            -- upvalues: ownerIsVerified (val), Text (upval), u90 (val), Skeleton (upval), FontSize_2 (val)
            if ownerName ~= nil and ownerName ~= "" and not u19 then
                return (React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                    {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {PaddingTop = UDim.new(0, u2.Padding.XSmall)}
                        ),
                        Content = React.createElement(
                            VerifiedBadges.EmojiWrapper,
                            {
                                emoji = if not ownerIsVerified then "" else VerifiedBadges.emoji.verified,
                                size = UDim2.new(1, 0, 0, 0),
                                automaticSize = Enum.AutomaticSize.Y,
                                horizontalAlignment = Enum.HorizontalAlignment.Left,
                            },
                            {
                                Text = React.createElement(
                                    Text,
                                    {
                                        tag = "size-full-0 auto-y text-body-medium text-align-x-left",
                                        TextWrapped = true,
                                        Text = u90.ownerBy,
                                    }
                                ),
                            }
                        ),
                    }
                ))
            end

            if u19 then
                return (React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                    {
                        UIPadding = React.createElement(
                            "UIPadding",
                            {PaddingTop = UDim.new(0, u2.Padding.XSmall)}
                        ),
                        Shimmer = React.createElement(
                            Skeleton,
                            {Size = UDim2.new(0.6, 0, 0, FontSize_2)}
                        ),
                    }
                ))
            end

            return nil
        end,
        v9
    )
    local u328 = useAbbreviatedNumberLocalization(membersCount)
    local v10 = {
        u19,
        u153,
        u230,
        u112,
        u2,
        membersCount,
        u328,
        hasSocialModules,
        u90,
        u108,
        FontSize_2,
    }
    v9 = React.useCallback(
        function()
            -- Line: 391
            -- upvalues: React (upval), View (upval), u108 (val), u2 (val), u19 (val), Skeleton (upval)
            -- upvalues: FontSize_2 (val), u153 (val), u230 (val), Text (upval), u112 (val), membersCount (val)
            -- upvalues: u328 (val), hasSocialModules (val), u90 (val)
            local v1
            local createElement = React.createElement
            local v2 = View
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {PaddingTop = UDim.new(0, u2.Padding.Medium)}
            v3.UIPadding = createElement_2("UIPadding", v4)

            if u19 then
                v1 = React.createElement(
                    Skeleton,
                    {Size = UDim2.new(0.4, 0, 0, FontSize_2)}
                )
            else
                local createElement_7, members

                if u153 == nil or not u230 then
                    if u153 ~= nil then
                        v1 = React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y text-body-medium text-align-x-left",
                                TextWrapped = true,
                                Text = u153,
                            }
                        )
                    elseif not membersCount or not (membersCount > 0) then
                        v1 = nil
                    else
                        createElement_7 = React.createElement
                        v4 = {
                            tag = "size-full-0 auto-y text-body-medium text-align-x-left",
                            TextWrapped = true,
                        }
                        members = if not hasSocialModules then u90.followers else u90.members
                        v4.Text = u328 .. " " .. members
                        v1 = createElement_7(Text, v4)
                    end
                elseif u230.subText then
                    local createElement_4 = React.createElement
                    v4 = {
                        tag = "text-body-medium text-align-x-left",
                        TextWrapped = true,
                        Text = u153,
                        Size = UDim2.fromOffset(math.ceil(u230.subText.X), (math.ceil(u230.subText.Y))),
                        AutomaticSize = Enum.AutomaticSize.None,
                    }
                    local v5 = {
                        UISizeConstraint = React.createElement(
                            "UISizeConstraint",
                            {
                                MaxSize = Vector2.new(if not u112 then (1 / 0) else u112 - u2.Padding.Medium * 2, (1 / 0)),
                            }
                        ),
                    }
                    v1 = createElement_4(Text, v4, v5)
                elseif u153 ~= nil then
                    v1 = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-align-x-left",
                            TextWrapped = true,
                            Text = u153,
                        }
                    )
                elseif not membersCount or not (membersCount > 0) then
                    v1 = nil
                else
                    createElement_7 = React.createElement
                    v4 = {tag = "size-full-0 auto-y text-body-medium text-align-x-left", TextWrapped = true}
                    members = if not hasSocialModules then u90.followers else u90.members
                    v4.Text = u328 .. " " .. members
                    v1 = createElement_7(Text, v4)
                end
            end

            v3.Content = v1

            return createElement(
                v2,
                {tag = "col size-full-0 auto-y", LayoutOrder = 3, ref = u108},
                v3
            )
        end,
        v10
    )
    local u352, u353 = React.useState(false)
    local useCallback_5 = React.useCallback
    local v11 = {a1.onJoin}
    local u360 = useCallback_5(
        function() -- Line: 452; upvalues: u352 (val), u353 (val), a1 (val)
            if not u352 then
                u353(true)

                if a1.onJoin then
                    a1.onJoin()
                end
            end
        end,
        v11
    )
    local useCallback_6 = React.useCallback
    local v12 = {a1.onClose, u352}
    local u367 = useCallback_6(
        function() -- Line: 461; upvalues: u352 (val), a1 (val)
            if not u352 and a1.onClose then
                a1.onClose()
            end
        end,
        v12
    )

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Small, onClose = u367},
        {
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 1},
                {
                    Content = React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y"},
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 0),
                                }
                            ),
                            GroupImage = v5(),
                            Title = v8(),
                            OwnerName = v6(),
                            SubContent = v9(),
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 2,
                    actions = React.useMemo(
                        function()
                            -- Line: 469
                            -- upvalues: u19 (val), ButtonVariant (upval), isAlreadyMember (val), isEligible (val)
                            -- upvalues: hasPendingRequest (val), u90 (val), u367 (val), u352 (val)
                            -- upvalues: hasSocialModules (val), u360 (val), enableInputDelayed (val), constants (upval)
                            if u19 then
                                return {
                                    {
                                        isLoading = true,
                                        isDisabled = true,
                                        variant = ButtonVariant.Standard,
                                    },
                                }
                            end

                            if not isAlreadyMember and isEligible and not hasPendingRequest then
                                local v1 = {}
                                local v2 = {variant = ButtonVariant.Emphasis}
                                local joinGroup = hasSocialModules and u90.joinGroup
                                    or u90.followGroup
                                v2.text = joinGroup
                                v2.onActivated = u360
                                v2.inputDelay = if not enableInputDelayed then
                                    nil
                                else
                                    constants.ACCEPT_DELAY_SECONDS
                                v2.isLoading = u352
                                v2.isDisabled = u352
                                local v3 = {
                                    variant = ButtonVariant.Standard,
                                    text = u90.notNowButton,
                                    onActivated = u367,
                                    isDisabled = u352,
                                }
                                v1[1] = v2
                                v1[2] = v3

                                return v1
                            end

                            return {
                                {
                                    variant = ButtonVariant.Standard,
                                    text = u90.closeButton,
                                    onActivated = u367,
                                    isDisabled = u352,
                                },
                            }
                        end,
                        {
                            u90,
                            u360,
                            u367,
                            enableInputDelayed,
                            hasPendingRequest,
                            isEligible,
                            isAlreadyMember,
                            u352,
                            hasSocialModules,
                        }
                    ),
                }
            ),
        }
    )
end