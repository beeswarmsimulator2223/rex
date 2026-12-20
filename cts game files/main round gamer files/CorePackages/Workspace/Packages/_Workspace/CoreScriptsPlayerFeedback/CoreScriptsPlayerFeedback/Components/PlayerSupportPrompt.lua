-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PlayerSupportPrompt
-- Decompile time: 77.79 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local Button = Foundation.Button
local Checkbox = Foundation.Checkbox
local Dropdown = Foundation.Dropdown
local Icon = Foundation.Icon
local TextArea = Foundation.TextArea
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local InputVariant = Foundation.Enums.InputVariant
local useTokens = Foundation.Hooks.useTokens
local BuilderIcons = require(Parent.BuilderIcons)
local IconVariant = BuilderIcons.IconVariant
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local constants = require(CoreScriptsPlayerFeedback.constants)
local useEscapeDismiss = require(CoreScriptsPlayerFeedback.Hooks.useEscapeDismiss)
local FFlagPlayerSupportPromptEventIngest = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportPromptEventIngest)
local PlayerSupportPromptTelemetry = require(CoreScriptsPlayerFeedback.Telemetry.PlayerSupportPromptTelemetry)
local FFlagEnablePlayerSupportCaptureAttachments = require(CoreScriptsPlayerFeedback.Flags.FFlagEnablePlayerSupportCaptureAttachments)
local FFlagEnablePlayerSupportSuggestionCategory = require(CoreScriptsPlayerFeedback.Flags.FFlagEnablePlayerSupportSuggestionCategory)

require(CoreScriptsPlayerFeedback.CaptureTypes)

local useCaptureUploads = require(CoreScriptsPlayerFeedback.Hooks.useCaptureUploads)
local useGalleryCaptures = require(CoreScriptsPlayerFeedback.Hooks.useGalleryCaptures)
local CapturePreviewTile = require(CoreScriptsPlayerFeedback.Components.CapturePreviewTile)
local CapturePickerGrid = require(CoreScriptsPlayerFeedback.Components.CapturePickerGrid)
local CapturePickerPreview = require(CoreScriptsPlayerFeedback.Components.CapturePickerPreview)
local getCaptureKey = require(CoreScriptsPlayerFeedback.Utils.getCaptureKey)
local PlayerSupportFields = require(CoreScriptsPlayerFeedback.Components.PlayerSupportFields)
local FFlagPlayerSupportSharedFormFields = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportSharedFormFields)
local FFlagPlayerSupportAlwaysShareUserId = require(CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportAlwaysShareUserId)
local u103 = React.memo(function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), useLocalization (val), React (val), CapturePreviewTile (val), Icon (val)
    -- upvalues: BuilderIcons (val), IconSize (val), IconVariant (val), Text (val), View (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = 0

    for i in a1.uploadStatuses do
        v2 = v2 + 1
    end

    local v3 = v2 > 0
    local v4 = useLocalization({
        CapturesAdd = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Add",
        CapturesHint = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Hint",
        CapturesEditSelection = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.EditSelection",
        CapturesUploadError = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.UploadError",
        CapturesHeading = {
            "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Heading",
            count = tostring(v2),
            max = tostring(a1.maxSelections),
        },
    })
    local v5 = {
        UIGridLayout = React.createElement(
            "UIGridLayout",
            {
                CellPadding = UDim2.new(0, 6, 0, 6),
                CellSize = UDim2.new(0, 80, 0, 80),
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2),
                PaddingRight = UDim.new(0, 2),
            }
        ),
    }
    local v6 = {}

    for j, k in a1.uploadStatuses do
        table.insert(
            v6,
            {key = j, captureStatus = k}
        )
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 104
            return (a1.captureStatus.order or 0) < (a2.captureStatus.order or 0)
        end
    )

    local v7 = 0
    local v8 = nil

    for n, m in v6, nil, v8 do
        v7 = v7 + 1
        local key = m.key
        v5[m.key] = (React.createElement(
            CapturePreviewTile,
            {
                capture = m.captureStatus.capture,
                status = m.captureStatus.status,
                failureReason = m.captureStatus.failureReason,
                layoutOrder = v7,
                onRemove = function() -- Line: 116; upvalues: a1 (val), key (val)
                    a1.onCaptureRemoved(key)
                end,
            }
        ))
    end

    if v3 then
        local createElement_3 = React.createElement
        v8 = {
            BackgroundColor3 = v1.Color.Surface.Surface_300.Color3,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Image = "",
            LayoutOrder = v7 + 1,
            Size = UDim2.new(0, 80, 0, 80),
        }
        v8[React.Event.Activated] = a1.onPickerOpen
        v5.EditSelectionButton = createElement_3(
            "ImageButton",
            v8,
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, 8)}
                ),
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                ImageIcon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = BuilderIcons.Icon.Image,
                        size = IconSize.Medium,
                        variant = IconVariant.Filled,
                        style = {Color3 = v1.Color.Content.Muted.Color3},
                    }
                ),
                Label = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-caption-small text-wrap content-muted",
                        LayoutOrder = 2,
                        Text = v4.CapturesEditSelection,
                    }
                ),
            }
        )
    end

    local v9 = false

    for i5, i6 in a1.uploadStatuses do
        if i6.status == "failed"
            and i6.failureReason ~= Enum.UploadCaptureResult.CaptureModerated then
            v9 = true
        end
    end

    local createElement_8 = React.createElement
    local v10 = {
        tag = "col gap-small size-full-0 auto-y",
        LayoutOrder = 3,
        GroupTransparency = if a1.category ~= "" then 0 else 0.75,
    }
    v10.padding = {top = UDim.new(0, 4), bottom = UDim.new(0, 4)}
    local v11 = {
        Heading = if not v3 then
            nil
        else
            React.createElement(
                Text,
                {
                    tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
                    LayoutOrder = 1,
                    Text = v4.CapturesHeading,
                    textStyle = v1.Color.Content.Emphasis,
                }
            ),
    }
    v11.PreviewGrid = if not v3 then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            },
            v5
        )
    v11.ErrorHint = if not v9 then
        nil
    else
        React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-alert",
                LayoutOrder = 3,
                Text = v4.CapturesUploadError,
            }
        )
    v11.EmptyRow = if v3 then
        nil
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = 2},
            {
                AddButton = React.createElement(
                    Button,
                    {
                        LayoutOrder = 1,
                        text = v4.CapturesAdd,
                        variant = ButtonVariant.Standard,
                        size = InputSize.Medium,
                        onActivated = a1.onPickerOpen,
                        isDisabled = a1.category == "",
                    }
                ),
                Hint = React.createElement(
                    Text,
                    {
                        tag = "fill size-full-0 text-body-medium text-wrap text-align-x-left content-muted",
                        LayoutOrder = 2,
                        Text = v4.CapturesHint,
                    }
                ),
            }
        )

    return createElement_8(View, v10, v11)
end)
local PLAYER_SUPPORT_CATEGORIES_REQUIRING_USER_ID = constants.PLAYER_SUPPORT_CATEGORIES_REQUIRING_USER_ID

return (React.memo(function(a1)
    -- Line: 268
    -- upvalues: useTokens (val), FFlagEnablePlayerSupportCaptureAttachments (val), useCaptureUploads (val)
    -- upvalues: useGalleryCaptures (val), React (val), constants (val), useLocalization (val)
    -- upvalues: FFlagEnablePlayerSupportSuggestionCategory (val), PLAYER_SUPPORT_CATEGORIES_REQUIRING_USER_ID (val)
    -- upvalues: FFlagPlayerSupportAlwaysShareUserId (val), getCaptureKey (val)
    -- upvalues: FFlagPlayerSupportPromptEventIngest (val), PlayerSupportPromptTelemetry (val), useEscapeDismiss (val)
    -- upvalues: FFlagPlayerSupportSharedFormFields (val), u103 (val), Dialog (val), CapturePickerPreview (val)
    -- upvalues: CapturePickerGrid (val), View (val), Text (val), PlayerSupportFields (val), Dropdown (val)
    -- upvalues: InputSize (val), InputVariant (val), TextArea (val), Checkbox (val), ButtonVariant (val)
    -- types: a1: table
    local u523, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = useTokens()
    local description = a1.description
    local setDescription = a1.setDescription
    local category = a1.category
    local setCategory = a1.setCategory
    local shareUserId = a1.shareUserId
    local setShareUserId = a1.setShareUserId
    local allowCreatorReply = a1.allowCreatorReply
    local setAllowCreatorReply = a1.setAllowCreatorReply
    local u22 = nil
    local u25 = nil
    local u31 = nil
    local u32 = nil
    local u38 = nil
    local u39 = nil
    local u45 = nil
    local u46 = nil

    if FFlagEnablePlayerSupportCaptureAttachments then
        u22 = useCaptureUploads()
        u25 = useGalleryCaptures()
        local v11, v12 = React.useState(false)
        u31 = v11
        u32 = v12
        v11, v12 = React.useState({})
        u38 = v11
        u39 = v12
        v11, v12 = React.useState(nil)
        u45 = v11
        u46 = v12
    end

    local MIN_FEEDBACK_LENGTH = constants.MIN_FEEDBACK_LENGTH
    local MAX_PLAYER_SUPPORT_LENGTH = constants.MAX_PLAYER_SUPPORT_LENGTH
    local v13 = useLocalization({
        Title = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Title",
        ReportAbuseLead = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ReportAbuse.Lead",
        ReportAbuseLink = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ReportAbuse.Link",
        CategoryLabel = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.Label",
        CategoryPlaceholder = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.Placeholder",
        CategoryItemBugReport = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.BugReport",
        CategoryItemDataRestoreRequest = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.DataRestoreRequest",
        CategoryItemPurchasingIssue = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.PurchasingIssue",
        CategoryItemSuggestion = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.Suggestion",
        CategoryItemOther = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Category.Other",
        DescriptionLabel = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Description.Label",
        DescriptionPlaceholderBugReport = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Placeholder.BugReport",
        DescriptionPlaceholderDataRestoreRequest = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Placeholder.DataRestoreRequest",
        DescriptionPlaceholderPurchasingIssue = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Placeholder.PurchasingIssue",
        DescriptionPlaceholderSuggestion = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Placeholder.Suggestion",
        DescriptionPlaceholderOther = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Placeholder.Other",
        ShareUserIdLabel = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ShareUserId.Label",
        ShareUserIdLabelRequired = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ShareUserId.LabelRequired",
        ShareUserIdHint = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.ShareUserId.Hint",
        Send = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Send",
        Add = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Add",
        Cancel = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Cancel",
        Select = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Select",
        Deselect = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Deselect",
        CapturesAdd = "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Add",
        DescriptionHint = {
            "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Description.CharacterLimitHint",
            MAX = tostring(MAX_PLAYER_SUPPORT_LENGTH),
        },
        AllowCreatorReplyLabel = if not setAllowCreatorReply then
            nil
        else
            "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.AllowCreatorReply.Label",
    })
    local v14 = {
        {id = "TICKET_CATEGORY_BUG_REPORT", text = v13.CategoryItemBugReport},
        {id = "TICKET_CATEGORY_DATA_RESTORE_REQUEST", text = v13.CategoryItemDataRestoreRequest},
        {id = "TICKET_CATEGORY_PURCHASING_ISSUE", text = v13.CategoryItemPurchasingIssue},
    }

    if FFlagEnablePlayerSupportSuggestionCategory then
        table.insert(
            v14,
            {id = "TICKET_CATEGORY_SUGGESTION", text = v13.CategoryItemSuggestion}
        )
    end

    table.insert(
        v14,
        {id = "TICKET_CATEGORY_OTHER", text = v13.CategoryItemOther}
    )

    local v15 = {
        TICKET_CATEGORY_BUG_REPORT = v13.DescriptionPlaceholderBugReport,
        TICKET_CATEGORY_DATA_RESTORE_REQUEST = v13.DescriptionPlaceholderDataRestoreRequest,
        TICKET_CATEGORY_PURCHASING_ISSUE = v13.DescriptionPlaceholderPurchasingIssue,
        TICKET_CATEGORY_OTHER = v13.DescriptionPlaceholderOther,
    }

    if FFlagEnablePlayerSupportSuggestionCategory then
        v15.TICKET_CATEGORY_SUGGESTION = v13.DescriptionPlaceholderSuggestion
    end

    local u99 = PLAYER_SUPPORT_CATEGORIES_REQUIRING_USER_ID[category] == true
    local u108 = FFlagPlayerSupportAlwaysShareUserId

    if u108 then
        u108 = a1.userIdAlwaysShared == true
    end

    local u119 = if not u108 then u99 or shareUserId else true
    local u134 = if not setAllowCreatorReply then nil else allowCreatorReply == false
    local u232 = 0
    local u235 = false
    local v16 = nil
    local u244 = nil
    local v17 = nil

    if FFlagEnablePlayerSupportCaptureAttachments then
        v1 = {category}
        v16 = React.useCallback(
            function() -- Line: 383; upvalues: category (val), u32 (ref)
                if category == "" then
                    return
                end

                u32(true)
            end,
            v1
        )
        v1 = {u31}

        React.useEffect(
            function() -- Line: 390; upvalues: u31 (ref), u39 (ref), u46 (ref), u22 (ref), u25 (ref)
                if not u31 then
                    u39({})
                    u46(nil)

                    return
                end

                local v1 = {}

                for i in u22.uploadStatuses do
                    v1[i] = true
                end

                u39(v1)
                u46(nil)
                u25.load()
            end,
            v1
        )

        local useMemo = React.useMemo
        v1 = {u25.captures, u38}
        local u231 = useMemo(
            function() -- Line: 406; upvalues: u25 (ref), u38 (ref), getCaptureKey (upval)
                local v1 = {}

                for i, j in u25.captures do
                    if u38[getCaptureKey(j)] then
                        table.insert(v1, j)
                    end
                end

                return v1
            end,
            v1
        )
        u232 = #u231
        u235 = u232 >= 5
        v1 = {u235}
        u244 = React.useCallback(
            function(a1) -- Line: 419; upvalues: getCaptureKey (upval), u39 (ref), u235 (ref)
                local u3 = getCaptureKey(a1)
                u39(function(a1) -- Line: 421; upvalues: u3 (val), u235 (upval)
                    local v1

                    if not (a1[u3] == true) and u235 then
                        return a1
                    end

                    local v2 = table.clone(a1)

                    if v1 then
                        v2[u3] = nil
                        return v2
                    end

                    v2[u3] = true

                    return v2
                end)
            end,
            v1
        )
        local u250 = next(u22.uploadStatuses) ~= nil

        function v17() -- Line: 437; upvalues: u232 (ref), u250 (val), u22 (ref), u231 (ref), u32 (ref)
            if u232 == 0 and not u250 then
                return
            end

            u22.onCapturesAdded(u231)
            u32(false)
        end
    end

    local v18 = nil

    if FFlagEnablePlayerSupportCaptureAttachments then
        local CaptureTime = if not u45 then nil else u45.CaptureTime
        local RobloxLocaleId = game:GetService("LocalizationService").RobloxLocaleId
        v18 = useLocalization({
            dateTime = {
                "CoreScripts.FeedbackPrompt.PlayerSupportPrompt.Captures.Picker.DateTime",
                date = if not CaptureTime then "" else CaptureTime:FormatLocalTime("L", RobloxLocaleId),
                time = if not CaptureTime then "" else CaptureTime:FormatLocalTime("LT", RobloxLocaleId),
            },
        })
    end

    local u379 = false

    if MIN_FEEDBACK_LENGTH <= #description then
        u379 = false

        if #description <= MAX_PLAYER_SUPPORT_LENGTH then
            u379 = false

            if category ~= "" then
                if not u22 then
                    u379 = not u22

                    if not u379 then
                        u379 = not u22.hasNonModerationFailure
                    end
                else
                    u379 = not u22.anyUploading

                    if u379 then
                        u379 = not u22

                        if not u379 then
                            u379 = not u22.hasNonModerationFailure
                        end
                    end
                end
            end
        end
    end

    if FFlagPlayerSupportPromptEventIngest then
        React.useEffect(
            function()
                -- Line: 468
                -- upvalues: PlayerSupportPromptTelemetry (upval), category (val), u119 (val), description (val)
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.Opened,
                    category = category,
                    shareUserId = u119,
                    descriptionLength = #description,
                })
            end,
            {}
        )
    end

    local useCallback_3 = React.useCallback
    local v19 = if not FFlagPlayerSupportPromptEventIngest then
        {
            description,
            category,
            u119,
            u134 or false,
            u379,
            u22 or false,
            a1.closePrompt,
        }
    else
        {
            description,
            category,
            u119,
            u99,
            u108,
            u134 or false,
            u379,
            u22 or false,
            a1.closePrompt,
        }
    v1 = useCallback_3(
        function()
            -- Line: 481
            -- upvalues: u379 (val), FFlagPlayerSupportPromptEventIngest (upval), PlayerSupportPromptTelemetry (upval)
            -- upvalues: category (val), u119 (val), u108 (val), u99 (val), u134 (val), description (val)
            -- upvalues: FFlagEnablePlayerSupportCaptureAttachments (upval), u22 (ref), a1 (val)
            if not u379 then
                return
            end

            if FFlagPlayerSupportPromptEventIngest then
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.Submitted,
                    category = category,
                    shareUserId = u119,
                    shareUserIdRequired = u108 or u99,
                    repliesDisabled = u134,
                    descriptionLength = #description,
                })
            end

            pcall(function()
                -- Line: 496
                -- upvalues: description (upval), category (upval), u119 (upval), u134 (upval)
                -- upvalues: FFlagEnablePlayerSupportCaptureAttachments (upval), u22 (upval)
                local SocialService = game:GetService("SocialService")

                if SocialService.SignalFeedbackSubmissionCompleted then
                    local v1 = {Description = description, Category = category}
                    v1.ShareUserIdPreference = if not u119 then
                        "SHARE_USER_ID_PREFERENCE_DO_NOT_SHARE"
                    else
                        "SHARE_USER_ID_PREFERENCE_SHARE"
                    v1.RepliesDisabled = u134

                    if FFlagEnablePlayerSupportCaptureAttachments then
                        local v2 = {}

                        for i, j in u22.uploadStatuses do
                            if j.status == "succeeded" and j.assetId ~= nil then
                                table.insert(v2, j.assetId)
                            end
                        end

                        if #v2 > 0 then
                            v1.AssetIds = v2
                        end
                    end

                    SocialService:SignalFeedbackSubmissionCompleted("", v1)
                end
            end)

            a1.closePrompt()
        end,
        v19
    )
    local useCallback_4 = React.useCallback
    local v20 = {a1.closePrompt, a1.onFormAbandoned}
    local u494 = useCallback_4(
        function() -- Line: 550; upvalues: a1 (val)
            pcall(function() -- Line: 551
                local SocialService = game:GetService("SocialService")

                if SocialService.SignalFeedbackSubmissionPermissionDenied then
                    SocialService:SignalFeedbackSubmissionPermissionDenied()
                end
            end)

            a1.onFormAbandoned()
            a1.closePrompt()
        end,
        v20
    )

    if not FFlagPlayerSupportPromptEventIngest then
        v19 = u494
    else
        v2 = {u494, category, u119, description}
        v19 = React.useCallback(
            function()
                -- Line: 562
                -- upvalues: PlayerSupportPromptTelemetry (upval), category (val), u119 (val), description (val)
                -- upvalues: u494 (val)
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.Dismissed,
                    dismissMethod = PlayerSupportPromptTelemetry.DismissMethod.DialogClose,
                    category = category,
                    shareUserId = u119,
                    descriptionLength = #description,
                })

                u494()
            end,
            v2
        )
    end

    if not FFlagPlayerSupportPromptEventIngest then
        u523 = u494
    else
        v3 = {u494, category, u119, description}
        u523 = React.useCallback(
            function()
                -- Line: 575
                -- upvalues: PlayerSupportPromptTelemetry (upval), category (val), u119 (val), description (val)
                -- upvalues: u494 (val)
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.Dismissed,
                    dismissMethod = PlayerSupportPromptTelemetry.DismissMethod.Escape,
                    category = category,
                    shareUserId = u119,
                    descriptionLength = #description,
                })

                u494()
            end,
            v3
        )
    end

    local useCallback_7 = React.useCallback
    local v21 = if not FFlagPlayerSupportPromptEventIngest then
        {a1.closePrompt, a1.onFormAbandoned}
    else
        {category, u119, description, a1.closePrompt, a1.onFormAbandoned}
    v2 = useCallback_7(
        function()
            -- Line: 595
            -- upvalues: FFlagPlayerSupportPromptEventIngest (upval), PlayerSupportPromptTelemetry (upval)
            -- upvalues: category (val), u119 (val), description (val), a1 (val)
            if FFlagPlayerSupportPromptEventIngest then
                PlayerSupportPromptTelemetry.log({
                    action = PlayerSupportPromptTelemetry.Action.ReportAbuseClicked,
                    category = category,
                    shareUserId = u119,
                    descriptionLength = #description,
                })
            end

            pcall(function() -- Line: 604
                local SocialService = game:GetService("SocialService")

                if SocialService.SignalFeedbackSubmissionPermissionDenied then
                    SocialService:SignalFeedbackSubmissionPermissionDenied()
                end
            end)

            a1.onFormAbandoned()
            a1.closePrompt()

            pcall(function() -- Line: 612
                local RobloxGui = game:GetService("CoreGui"):FindFirstChild("RobloxGui")
                local Modules = RobloxGui and RobloxGui:FindFirstChild("Modules") or nil
                local Settings = Modules and Modules:FindFirstChild("Settings") or nil
                local SettingsHub = Settings and Settings:FindFirstChild("SettingsHub") or nil

                if not SettingsHub then
                    return
                end

                local v1 = require(SettingsHub)
                v1:SetVisibility(true, false, v1.Instance.ReportAbusePage)
            end)
        end,
        v21
    )

    if not FFlagEnablePlayerSupportCaptureAttachments then
        v3 = u523
    else
        local v22 = {u45, u31, u523}
        v3 = React.useCallback(
            function() -- Line: 631; upvalues: u45 (ref), u46 (ref), u31 (ref), u32 (ref), u523 (val)
                if u45 then
                    u46(nil)
                    return
                end

                if u31 then
                    u32(false)
                    return
                end

                u523()
            end,
            v22
        )
    end

    useEscapeDismiss("PlayerSupportPromptCancel", v3)

    v21 = if not FFlagPlayerSupportSharedFormFields or not FFlagEnablePlayerSupportCaptureAttachments then
        nil
    else
        React.createElement(
            u103,
            {
                maxSelections = 5,
                uploadStatuses = u22.uploadStatuses,
                category = category,
                onCaptureRemoved = u22.onCaptureRemoved,
                onPickerOpen = v16,
            }
        )
    local createElement_2 = React.createElement
    local Root = Dialog.Root
    local v23 = {}
    local createElement_3 = React.createElement
    local Title = Dialog.Title
    local v24 = {}
    local dateTime = if not FFlagEnablePlayerSupportCaptureAttachments then
        if not FFlagEnablePlayerSupportCaptureAttachments then
            v13.Title
        else
            if not u31 then v13.Title else v13.CapturesAdd
    else
        if not u31 then
            if not FFlagEnablePlayerSupportCaptureAttachments then
                v13.Title
            else
                if not u31 then v13.Title else v13.CapturesAdd
        else
            if u45 == nil then
                if not FFlagEnablePlayerSupportCaptureAttachments then
                    v13.Title
                else
                    if not u31 then v13.Title else v13.CapturesAdd
            else
                if u45.CaptureTime == nil then v13.CapturesAdd else v18.dateTime
    v24.text = dateTime
    v23.Title = createElement_3(Title, v24)

    if not FFlagEnablePlayerSupportCaptureAttachments or not u31 then
        local createElement_7 = React.createElement
        local Content_2 = Dialog.Content
        v5 = {}
        local createElement_8 = React.createElement
        v7 = {
            tag = "col gap-medium size-full-0 auto-y",
            padding = {top = UDim.new(0, -(v10.Gap.XLarge - v10.Gap.Large))},
        }
        v8 = {}
        local createElement_9 = React.createElement
        local v25 = {
            Lead = React.createElement(
                Text,
                {tag = "auto-xy", LayoutOrder = 1, Text = v13.ReportAbuseLead}
            ),
        }
        local createElement_11 = React.createElement
        local v26 = {
            RichText = true,
            tag = "auto-xy",
            LayoutOrder = 2,
            Text = v13.ReportAbuseLink,
            onActivated = v2,
            selection = {Selectable = true},
        }
        v25.Link = createElement_11(Text, v26)
        v8.ReportAbuseRow = createElement_9(
            View,
            {tag = "row gap-small auto-y", LayoutOrder = 0},
            v25
        )
        v8.FormFields = if not FFlagPlayerSupportSharedFormFields then
            nil
        else
            React.createElement(
                PlayerSupportFields,
                {
                    categoryOptions = v14,
                    category = category,
                    setCategory = setCategory,
                    description = description,
                    setDescription = setDescription,
                    descriptionPlaceholder = v15[category] or "",
                    shareUserId = u119,
                    setShareUserId = setShareUserId,
                    forceShareUserId = u99,
                    hideShareUserId = u108,
                    allowCreatorReply = allowCreatorReply,
                    setAllowCreatorReply = setAllowCreatorReply,
                    labels = v13,
                    captureSection = v21,
                }
            )
        v8.CategorySection = if not FFlagPlayerSupportSharedFormFields then
            React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 1},
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
                            LayoutOrder = 1,
                            Text = v13.CategoryLabel,
                            textStyle = v10.Color.Content.Emphasis,
                        }
                    ),
                    DropdownBorder = React.createElement(
                        View,
                        {
                            tag = "radius-medium",
                            LayoutOrder = 2,
                            Size = UDim2.new(1, -v10.Stroke.Standard * 2, 0, 0),
                            Position = UDim2.new(0, v10.Stroke.Standard, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            stroke = {
                                Color = v10.Color.Stroke.Default.Color3,
                                Thickness = v10.Stroke.Standard,
                                Transparency = v10.Color.Stroke.Default.Transparency,
                            },
                            cornerRadius = UDim.new(0, v10.Radius.Medium),
                        },
                        {
                            Dropdown = React.createElement(
                                Dropdown.Root,
                                {
                                    label = "",
                                    value = if category == "" then nil else category,
                                    placeholder = v13.CategoryPlaceholder,
                                    items = v14,
                                    size = InputSize.Medium,
                                    variant = InputVariant.Utility,
                                    width = UDim.new(1, 0),
                                    onItemChanged = function(a1) -- Line: 767; upvalues: setCategory (val)
                                        setCategory((tostring(a1)))
                                    end,
                                }
                            ),
                        }
                    ),
                }
            )
        else
            nil
        v8.Description = if not FFlagPlayerSupportSharedFormFields then
            React.createElement(
                View,
                {
                    tag = "col gap-small size-full-0 auto-y",
                    LayoutOrder = 2,
                    GroupTransparency = if category ~= "" then 0 else 0.75,
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "size-0 auto-xy text-title-medium text-wrap text-align-x-left text-align-y-top",
                            LayoutOrder = 1,
                            Text = v13.DescriptionLabel,
                            textStyle = v10.Color.Content.Emphasis,
                        }
                    ),
                    InputBorderSlot = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y", LayoutOrder = 2},
                        {
                            InputBorder = React.createElement(
                                View,
                                {
                                    tag = "radius-medium",
                                    Size = UDim2.new(1, -v10.Stroke.Standard * 2, 0, 0),
                                    Position = UDim2.new(0, v10.Stroke.Standard, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    stroke = {
                                        Color = v10.Color.Stroke.Default.Color3,
                                        Thickness = v10.Stroke.Standard,
                                        Transparency = v10.Color.Stroke.Default.Transparency,
                                    },
                                    cornerRadius = UDim.new(0, v10.Radius.Medium),
                                },
                                {
                                    Input = React.createElement(
                                        TextArea,
                                        {
                                            label = "",
                                            hint = "",
                                            numLines = 4,
                                            text = description,
                                            onChanged = setDescription,
                                            placeholder = v15[category] or "",
                                            width = UDim.new(1, 0),
                                            variant = InputVariant.Utility,
                                            size = InputSize.Medium,
                                            isDisabled = category == "",
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Hint = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left text-align-y-top",
                            LayoutOrder = 3,
                            Text = v13.DescriptionHint,
                            textStyle = v10.Color.Content.Emphasis,
                        }
                    ),
                }
            )
        else
            nil
        v8.CapturesSection = if FFlagPlayerSupportSharedFormFields
            or not FFlagEnablePlayerSupportCaptureAttachments then
            nil
        else
            React.createElement(
                u103,
                {
                    maxSelections = 5,
                    uploadStatuses = u22.uploadStatuses,
                    category = category,
                    onCaptureRemoved = u22.onCaptureRemoved,
                    onPickerOpen = v16,
                }
            )

        if not FFlagPlayerSupportSharedFormFields then
            local createElement_24 = React.createElement
            v25 = {}
            local createElement_25 = React.createElement
            v26 = {LayoutOrder = 1}
            local ShareUserIdLabelRequired = if not u99 then
                v13.ShareUserIdLabel
            else
                v13.ShareUserIdLabelRequired
            v26.label = ShareUserIdLabelRequired
            v26.isChecked = u119
            v26.isDisabled = u99

            function v26.onActivated(a1) -- Line: 848; upvalues: setShareUserId (val); types: a1: boolean
                setShareUserId(a1)
            end

            v26.size = InputSize.Medium
            v25.Checkbox = createElement_25(Checkbox, v26)
            v25.HintRow = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 2,
                    padding = {
                        left = UDim.new(0, v10.Size.Size_600 + v10.Gap.Medium),
                    },
                },
                {
                    Hint = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                            Text = v13.ShareUserIdHint,
                        }
                    ),
                }
            )
            v9 = createElement_24(
                View,
                {
                    tag = "col gap-xsmall size-full-0 auto-y",
                    LayoutOrder = if not FFlagEnablePlayerSupportCaptureAttachments then 3 else 4,
                },
                v25
            )
        else
            v9 = nil
        end

        v8.ShareCheckboxRow = v9
        v5.Body = createElement_8(View, v7, v8)
        v4 = createElement_7(
            Content_2,
            {LayoutOrder = 1},
            v5
        )
    else
        local createElement_4 = React.createElement
        local Content = Dialog.Content
        v5 = {}
        v6 = if u45 == nil then
            React.createElement(
                CapturePickerGrid,
                {
                    maxSelections = 5,
                    captures = u25.captures,
                    isLoading = u25.isLoading,
                    hasMore = u25.hasMore,
                    selectedKeys = u38,
                    onToggle = u244,
                    onPreview = function(a1) -- Line: 683; upvalues: u46 (ref)
                        u46(a1)
                    end,
                    onLoadMore = u25.loadMore,
                }
            )
        else
            React.createElement(
                CapturePickerPreview,
                {capture = u45}
            )
        v5.PickerBody = v6
        v4 = createElement_4(
            Content,
            {LayoutOrder = 1},
            v5
        )
    end

    v23.Content = v4

    if not FFlagEnablePlayerSupportCaptureAttachments or not u31 then
        local createElement_29 = React.createElement
        local Actions_2 = Dialog.Actions
        v24 = {LayoutOrder = 2}
        v5 = {}
        v6 = {text = v13.Send}
        local Emphasis_2 = if not u379 then ButtonVariant.Standard else ButtonVariant.Emphasis
        v6.variant = Emphasis_2
        v6.onActivated = v1
        v6.isDisabled = not u379
        v5[1] = v6
        v24.actions = v5
        v4 = createElement_29(Actions_2, v24)
    else
        local v27
        local createElement_28 = React.createElement
        local Actions = Dialog.Actions
        v24 = {LayoutOrder = 2}

        if u45 == nil then
            v5 = {}
            v6 = {text = v13.Add}
            local Emphasis = if not (u232 > 0) then
                ButtonVariant.Standard
            else
                ButtonVariant.Emphasis
            v6.variant = Emphasis
            v27 = false

            if u232 == 0 then
                v27 = not next(u22.uploadStatuses)
            end

            v6.isDisabled = v27
            v6.onActivated = v17
            v27 = {
                text = v13.Cancel,
                variant = ButtonVariant.Standard,
                onActivated = function() -- Line: 910; upvalues: u32 (ref)
                    u32(false)
                end,
            }
            v5[1] = v6
            v5[2] = v27
        else
            v7 = u38[getCaptureKey(u45)] == true or not u235
            v5 = {}
            v8 = {}
            local Deselect = if not v27 then v13.Select else v13.Deselect
            v8.text = Deselect
            local SoftEmphasis = if not v27 then
                if not v7 then ButtonVariant.Standard else ButtonVariant.Emphasis
            else
                ButtonVariant.SoftEmphasis
            v8.variant = SoftEmphasis
            v8.isDisabled = not v7 and not v27

            function v8.onActivated() -- Line: 884; upvalues: u244 (ref), u45 (ref), u46 (ref)
                u244(u45)
                u46(nil)
            end

            v9 = {
                text = v13.Cancel,
                variant = ButtonVariant.Standard,
                onActivated = function() -- Line: 892; upvalues: u46 (ref)
                    u46(nil)
                end,
            }
            v5[1] = v8
            v5[2] = v9
        end

        v24.actions = v5
        v4 = createElement_28(Actions, v24)
    end

    v23.Actions = v4

    return (createElement_2(
        Root,
        {hasBackdrop = true, onClose = v19},
        v23
    ))
end))