-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.TransferRobuxConfirmSheet
-- Decompile time: 40.57 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local View = Foundation.View
local Text = Foundation.Text
local FillBehavior = Foundation.Enums.FillBehavior
local Enums = Foundation.Enums
local IconVariant = Foundation.Enums.IconVariant
local getIconRichText = Foundation.Utility.getIconRichText
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TransferRobuxHeader = require(CurrencyTransfers.Components.Generic.TransferRobuxHeader)
local TransferProfileThumbnail = require(CurrencyTransfers.Components.Generic.TransferProfileThumbnail)
local RobuxText = require(CurrencyTransfers.Components.Generic.RobuxText)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local setTransferPromptState = require(CurrencyTransfers.Actions.Send.setTransferPromptState)
local processTransfer = require(CurrencyTransfers.Actions.Send.processTransfer)
local PromptState = require(CurrencyTransfers.Enums.PromptState)
local TransferOrigination = require(CurrencyTransfers.Enums.TransferOrigination)
local TransferBenefitSource = require(CurrencyTransfers.Enums.TransferBenefitSource)
local CurrencyTransferTelemetry = require(CurrencyTransfers.Events.CurrencyTransferTelemetry)
local RobuxTransferFlowEventName = require(CurrencyTransfers.Enums.RobuxTransferFlowEventName)
local logCurrencyTransferCounter = require(CurrencyTransfers.Utils.logCurrencyTransferCounter)
local logRobuxTransferFlowEvent = require(CurrencyTransfers.Utils.logRobuxTransferFlowEvent)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)
local FFlagShowRemainingTransfersForNonPlus = require(CurrencyTransfers.Flags.FFlagShowRemainingTransfersForNonPlus)
local GetFFlagCurrencyTransferFlowUIImprovementFix = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFlowUIImprovementFix)
local GetFIntCurrencyTransferDeveloperCommissionRate = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferDeveloperCommissionRate)
local GetFIntCurrencyTransferPlatformFeeRate = require(CurrencyTransfers.Flags.GetFIntCurrencyTransferPlatformFeeRate)
local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 64
    -- upvalues: useLocalization (val), TransferLocalizationKeys (val), useTransferStore (val), React (val)
    -- upvalues: logCurrencyTransferCounter (val), CurrencyTransferTelemetry (val), SharedFlags (val)
    -- upvalues: logRobuxTransferFlowEvent (val), RobuxTransferFlowEventName (val), SignalsReact (val)
    -- upvalues: TransferOrigination (val), FFlagShowRemainingTransfersForNonPlus (val), TransferBenefitSource (val)
    -- upvalues: formatNumber (val), LocalizationService (val), GetFFlagCurrencyTransferFocusNavigation (val)
    -- upvalues: useTransferSheetFocus (val), GetFFlagCurrencyTransferFlowUIImprovementFix (val)
    -- upvalues: GetFIntCurrencyTransferDeveloperCommissionRate (val), GetFIntCurrencyTransferPlatformFeeRate (val)
    -- upvalues: Sheet (val), TransferRobuxHeader (val), View (val), TransferProfileThumbnail (val), Text (val)
    -- upvalues: getIconRichText (val), Enums (val), IconVariant (val), RobuxText (val), Button (val)
    -- upvalues: setTransferPromptState (val), PromptState (val), processTransfer (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val), Foundation (val)
    -- types: a1: table
    local u5 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxConfirmSheet)
    local u7 = useTransferStore()
    local v1 = {u7}

    React.useEffect(
        function()
            -- Line: 69
            -- upvalues: logCurrencyTransferCounter (upval), u7 (val), CurrencyTransferTelemetry (upval)
            -- upvalues: SharedFlags (upval), logRobuxTransferFlowEvent (upval), RobuxTransferFlowEventName (upval)
            logCurrencyTransferCounter(u7, CurrencyTransferTelemetry.CurrencyTransferConfirmSheetShownCounter)

            if SharedFlags.FFlagEnableRobuxTransferFlowEventIngest then
                logRobuxTransferFlowEvent(u7, RobuxTransferFlowEventName.confirm_shown)
            end

            return nil
        end,
        v1
    )

    local u18 = SignalsReact.useSignalState(u7.getRobuxBalanceAmount) or 0
    local u23 = SignalsReact.useSignalState(u7.getSelectedAmount) or 0
    local u26 = u7.getUserRelationshipDetail(false)
    local u29 = u7.getRecipient(false)
    local u36 = u7.getTransferOrigination(false) == TransferOrigination.InExperience
    local v2 = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        SignalsReact.useSignalState(u7.getTransferBenefitSource)
    local v3 = if not FFlagShowRemainingTransfersForNonPlus then
        nil
    else
        SignalsReact.useSignalState(u7.getNumFreeTransfersRemaining)
    local v4 = FFlagShowRemainingTransfersForNonPlus

    if v4 then
        v4 = u36

        if v4 then
            v4 = false

            if v2 == TransferBenefitSource.Free then
                v4 = v3 ~= nil
            end
        end
    end

    local v5 = if not v4 then
        nil
    else
        if v3 == 1 then nil else formatNumber(LocalizationService.RobloxLocaleId, v3)
    local v6 = useLocalization({
        AgeEstimationFreeTransfersRemaining = if not v4 or v5 == nil or v3 == 1 then
            nil
        else
            {
                "Features.Transfers.RobuxTransfer.Disclaimer.AgeEstimationTransferFreeRemaining",
                numFreeTransfersRemaining = v5,
            },
        AgeEstimationFreeTransfersRemainingSingular = if not v4 then
            nil
        else
            if v3 ~= 1 then
                nil
            else
                "Features.Transfers.RobuxTransfer.Disclaimer.AgeEstimationFreeRemainingSingular",
    })
    local triggerOnClose = u7.triggerOnClose
    local v7 = nil
    local v8 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v9, v10 = useTransferSheetFocus(triggerOnClose)
        v7 = v9
        v8 = v10
    end

    local year = os.date("*t").year
    local u136, u137 = React.useState(u26)
    local v11, u153 = React.useState(u29)
    local v12 = {u26}

    React.useEffect(
        function() -- Line: 121; upvalues: u26 (val), u137 (val)
            if u26 then
                u137(u26)
            end
        end,
        v12
    )

    v12 = {u29}
    React.useEffect(
        function() -- Line: 127; upvalues: u29 (val), u153 (val)
            if u29 then
                u153(u29)
            end
        end,
        v12
    )

    local useMemo = React.useMemo
    v12 = {
        year,
        u136,
        u5.ConnectedYear,
        u5.ConnectedMonths,
        u5.ConnectedMonthsSingular,
        u5.ConnectedDays,
        u5.ConnectedDaysSingular,
        u5.NewConnection,
    }
    local v13 = useMemo(
        function()
            -- Line: 134
            -- upvalues: GetFFlagCurrencyTransferFlowUIImprovementFix (upval), u136 (val), u5 (val), year (val)
            local v1

            if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
                if u136 and u136.friendSinceYear then
                    v1 = year - u136.friendSinceYear

                    if v1 == 0 then
                        return u5.NewConnection
                    end

                    return string.gsub(u5.ConnectedYear, "{year}", (tostring(v1)))
                end

                return u5.NewConnection
            end

            if u136 and u136.friendSinceDate then
                local friendSinceDate = u136.friendSinceDate
                v1 = os.time()
                local v2 = math.floor(
                    (v1
                        - (os.time({
                            hour = 0,
                            min = 0,
                            sec = 0,
                            year = friendSinceDate.year,
                            month = friendSinceDate.month,
                            day = friendSinceDate.day,
                        })))
                        / 86400
                )

                if v2 < 1 then
                    return u5.NewConnection
                end

                local v3 = os.date("*t", v1)
                local v4 = (v3.year - friendSinceDate.year) * 12
                    + (v3.month - friendSinceDate.month)

                if v3.day < friendSinceDate.day then
                    v4 = v4 - 1
                end

                if v4 >= 12 then
                    return string.gsub(u5.ConnectedYear, "{year}", (tostring((math.floor(v4 / 12)))))
                end

                if v4 >= 1 then
                    if v4 <= 1 then
                        return string.gsub(u5.ConnectedMonthsSingular, "{amount}", (tostring(v4)))
                    end

                    return string.gsub(u5.ConnectedMonths, "{amount}", (tostring(v4)))
                end

                if v2 <= 1 then
                    return string.gsub(u5.ConnectedDaysSingular, "{amount}", (tostring(v2)))
                end

                return string.gsub(u5.ConnectedDays, "{amount}", (tostring(v2)))
            end

            return u5.NewConnection
        end,
        v12
    )
    local useMemo_2 = React.useMemo
    local v14 = {
        u136.mutualFriendsCount,
        u136.areFriends,
        u5.MutualConnection,
        u5.MutualConnectionSingular,
    }
    local v15 = useMemo_2(
        function() -- Line: 197; upvalues: u136 (val), GetFFlagCurrencyTransferFlowUIImprovementFix (upval), u5 (val)
            local mutualFriendsCount = u136.mutualFriendsCount

            if GetFFlagCurrencyTransferFlowUIImprovementFix()
                and u136.areFriends
                and mutualFriendsCount <= 1 then
                return string.gsub(u5.MutualConnectionSingular, "{amount}", (tostring(mutualFriendsCount)))
            end

            return string.gsub(u5.MutualConnection, "{amount}", (tostring(mutualFriendsCount)))
        end,
        v14
    )
    local useMemo_3 = React.useMemo
    local v16 = {u136.userAccountSinceYear}
    v12 = useMemo_3(
        function() -- Line: 216; upvalues: u5 (val), u136 (val)
            return string.gsub(u5.JoinedInYear, "{year}", (tostring(u136.userAccountSinceYear)))
        end,
        v16
    )
    local useMemo_4 = React.useMemo
    local v17 = {}
    local RecipientWillGet = u5.RecipientWillGet
    local RecipientWillGetInGame = u5.RecipientWillGetInGame
    local RecipientWillGetInApp = u5.RecipientWillGetInApp
    v17[1] = u36
    v17[2] = u23
    v17[3] = RecipientWillGet
    v17[4] = RecipientWillGetInGame
    v17[5] = RecipientWillGetInApp
    v17[6] = GetFFlagCurrencyTransferFlowUIImprovementFix()
    v14 = useMemo_4(
        function()
            -- Line: 221
            -- upvalues: GetFFlagCurrencyTransferFlowUIImprovementFix (upval), u36 (val), u23 (val)
            -- upvalues: GetFIntCurrencyTransferDeveloperCommissionRate (upval)
            -- upvalues: GetFIntCurrencyTransferPlatformFeeRate (upval), u5 (val)
            if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
                if u36 and u23 then
                    return (string.gsub(u5.RecipientWillGet, "{amount}", (tostring((math.ceil(u23 * (1 - ((GetFIntCurrencyTransferDeveloperCommissionRate()) + (GetFIntCurrencyTransferPlatformFeeRate())) / 100)))))))
                end

                return nil
            end

            if u36 and u23 then
                return (string.gsub(string.gsub(u5.RecipientWillGetInGame, "{amount}", (tostring((math.ceil(u23 * (1 - ((GetFIntCurrencyTransferDeveloperCommissionRate()) + (GetFIntCurrencyTransferPlatformFeeRate())) / 100)))))), "{commissionPercentage}", (tostring((GetFIntCurrencyTransferDeveloperCommissionRate())))))
            end

            if u23 then
                return string.gsub(u5.RecipientWillGetInApp, "{amount}", (tostring(u23)))
            end

            return nil
        end,
        v17
    )
    v16 = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
        "auto-xy text-caption-small text-align-x-center content-muted"
    else
        "size-full-0 auto-y text-body-small text-wrap text-align-x-center content-default"
    local v18 = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
        "col gap-xlarge align-x-center bg-shift-100 align-y-center radius-medium padding-large"
    else
        "col gap-xlarge align-x-center bg-shift-100 size-full-0 auto-y radius-medium padding-large"
    local v19 = GetFFlagCurrencyTransferFlowUIImprovementFix() and not u136.areFriends
    local AgeEstimationDisclaimer = u5.AgeEstimationDisclaimer

    if v4 then
        AgeEstimationDisclaimer = if v3 ~= 1 then
            v6.AgeEstimationFreeTransfersRemaining
        else
            v6.AgeEstimationFreeTransfersRemainingSingular
    end

    local createElement = React.createElement
    local Root = Sheet.Root
    local v20 = {
        Header = React.createElement(
            Sheet.Header,
            {},
            {
                TransferRobuxHeader = React.createElement(
                    TransferRobuxHeader,
                    {titleText = u5.SendRobux, robuxBalanceAmount = u18}
                ),
            }
        ),
    }
    local createElement_4 = React.createElement
    local Content = Sheet.Content
    local v21 = {}
    local createElement_5 = React.createElement
    local v22 = {}
    local createElement_6 = React.createElement
    local v23 = {
        RecipientProfile = if not v11 or not v11.targetId then
            nil
        else
            React.createElement(
                TransferProfileThumbnail,
                {
                    showUsername = true,
                    layoutOrder = 1,
                    userId = tostring(v11.targetId),
                    username = v11.targetName,
                    displayName = v11.targetDisplayName,
                    size = UDim2.fromOffset(60, 60),
                    thumbnailSize = Enum.ThumbnailSize.Size48x48,
                }
            ),
    }
    local createElement_8 = React.createElement
    local v24 = {}
    local createElement_9 = React.createElement
    local v25 = {
        ConnectedDetail = if not u136 or not u136.areFriends then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium content-default text-no-wrap",
                    RichText = true,
                    LayoutOrder = 1,
                    Text = ("%* %*"):format(getIconRichText(Enums.IconName.Calendar, IconVariant.Filled), v13),
                }
            ),
    }
    v25.Spacer = if not u136 or not u136.areFriends then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 2, Size = UDim2.new(0, 8, 0, 0)}
        )
    v25.MutualDetail = React.createElement(
        Text,
        {
            tag = "auto-xy text-body-medium content-default text-no-wrap",
            RichText = true,
            LayoutOrder = 3,
            Text = ("%* %*"):format(getIconRichText(Enums.IconName.TwoPeople, IconVariant.Filled), v15),
        }
    )
    v25.Spacer2 = if not v19 then
        nil
    else
        React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = 4, Size = UDim2.new(0, 8, 0, 0)}
        )
    v25.InlineJoinedDetail = if not v19 then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium content-default text-no-wrap",
                RichText = true,
                LayoutOrder = 5,
                Text = ("%* %*"):format(getIconRichText(Enums.IconName.CircleI, IconVariant.Filled), v12),
            }
        )
    v24.FirstRow = createElement_9(
        View,
        {tag = "row align-x-center align-y-center auto-xy", LayoutOrder = 1},
        v25
    )
    v24.JoinedDetail = if not v19 then
        React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium content-default text-no-wrap padding-y-xsmall",
                RichText = true,
                LayoutOrder = 2,
                Text = ("%* %*"):format(getIconRichText(Enums.IconName.CircleI, IconVariant.Filled), v12),
            }
        )
    else
        nil
    v23.InfoRow = createElement_8(
        View,
        {tag = "col gap-medium align-x-center align-y-start auto-y size-full-0", LayoutOrder = 2},
        v24
    )
    v22.ProfileCard = createElement_6(
        View,
        {
            LayoutOrder = 1,
            Size = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then UDim2.new(1, 0, 0, 250) else nil,
            tag = v18,
        },
        v23
    )
    local createElement_16 = React.createElement
    v23 = {
        Amount = React.createElement(
            RobuxText,
            {layoutOrder = 1, amount = u23 or 0}
        ),
        RecipientText = if not v14 then nil else React.createElement(
            Text,
            {LayoutOrder = 2, Text = v14, tag = v16}
        ),
    }
    v22.AmountDisplay = createElement_16(
        View,
        {
            LayoutOrder = 2,
            tag = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
                "col align-x-center align-y-center size-full-2000 radius-medium bg-shift-100"
            else
                "col align-x-center align-y-center size-full-0 auto-y radius-medium bg-shift-100 padding-large",
        },
        v23
    )
    v21.SheetContentContainer = createElement_5(
        View,
        {tag = "col gap-large auto-y size-full-0 align-x-center"},
        v22
    )
    v20.Content = createElement_4(
        Content,
        {LayoutOrder = 2},
        v21
    )
    v20.Actions = React.createElement(
        Sheet.Actions,
        {LayoutOrder = 3},
        {
            React.createElement(
                View,
                {tag = "col align-x-center align-y-center gap-medium size-full-1000"},
                {
                    React.createElement(
                        View,
                        {tag = "row gap-small size-full-0 auto-y", LayoutOrder = 1},
                        {
                            SendButton = React.createElement(
                                Button,
                                {
                                    LayoutOrder = 1,
                                    ref = v8,
                                    text = u5.Send,
                                    onActivated = function()
                                        -- Line: 413
                                        -- upvalues: u23 (val), u18 (val), setTransferPromptState (upval), u7 (val)
                                        -- upvalues: PromptState (upval), processTransfer (upval)
                                        if u23 and u18 < u23 then
                                            setTransferPromptState(u7, PromptState.TransferInsufficientBalance)
                                            return
                                        end

                                        processTransfer(u7, u23 or 0)
                                    end,
                                    inputDelay = if not u36 then nil else 2.5,
                                    variant = ButtonVariant.Emphasis,
                                    fillBehavior = FillBehavior.Fill,
                                }
                            ),
                            EditButton = if u36 then
                                nil
                            else
                                React.createElement(
                                    Button,
                                    {
                                        LayoutOrder = 2,
                                        text = u5.Edit,
                                        onActivated = function()
                                            -- Line: 428
                                            -- upvalues: setTransferPromptState (upval), u7 (val), PromptState (upval)
                                            setTransferPromptState(u7, PromptState.TransferInput)
                                        end,
                                        variant = ButtonVariant.Standard,
                                        fillBehavior = FillBehavior.Fill,
                                    }
                                ),
                        }
                    ),
                    Disclaimer = React.createElement(
                        Foundation.Text,
                        {
                            tag = "wrap size-full-0 auto-y text-caption-small text-wrap text-align-x-left",
                            LayoutOrder = 2,
                            Text = AgeEstimationDisclaimer,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(
        Root,
        {preferCenterSheet = true, onClose = triggerOnClose, ref = v7},
        v20
    )
end