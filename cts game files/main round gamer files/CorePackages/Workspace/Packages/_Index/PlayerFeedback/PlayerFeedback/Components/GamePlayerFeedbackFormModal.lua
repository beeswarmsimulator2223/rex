-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerFeedback.PlayerFeedback.Components.GamePlayerFeedbackFormModal
-- Decompile time: 30.88 ms

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local Parent = PlayerFeedback.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local ButtonStack = UIBlox.App.Button.ButtonStack
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local t = require(Parent.t)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local RoactNetworking = RoactServiceTags.RoactNetworking
local ToastRodux = require(Parent.ToastRodux)
local SetNetworkingErrorToast = require(Parent.RobloxAppToastsRodux).Thunks.SetNetworkingErrorToast
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local GetFFlagEdpPlayerFeedbackCommentsOnly = require(Parent.SharedFlags).GetFFlagEdpPlayerFeedbackCommentsOnly
local UserInputService = game:GetService("UserInputService")
local SubmitGamePlayerFeedback = require(PlayerFeedback.Thunks.SubmitGamePlayerFeedback)

require(PlayerFeedback.Types)

local PlayerFeedbackEvents = require(PlayerFeedback.Analytics.Events.PlayerFeedbackEvents)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local FFlagEnableAbuseReportRevampFlow = require(Parent.SharedFlags).FFlagEnableAbuseReportRevampFlow
local u147 = game:DefineFastFlag("EnableAbuseReportRevampFeedback", false)
local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport
local u157 = game:DefineFastFlag("AddThumbnailReportToPlayerFeedback", false)
local useState = React.useState
local useEffect = React.useEffect

local function CategoryCheckboxes(a1)
    -- Line: 71
    -- upvalues: React (val), Cryo (val), Checkbox (val)
    -- types: a1: table
    local v1
    local category = a1.category
    local selectedCategoryIds = a1.selectedCategoryIds
    local onOptionSelected = a1.onOptionSelected
    local v2 = {
        layout = React.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
    }
    v2.padding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, -8)}
    )
    local v3 = {selectedCategoryIds}
    local v4 = React.useCallback(
        function(a1) -- Line: 83; upvalues: Cryo (upval), selectedCategoryIds (val), onOptionSelected (val)
            return function(a1_2)
                -- Line: 84
                -- upvalues: Cryo (upval), selectedCategoryIds (upval), a1 (val), onOptionSelected (upval)
                local v1

                if not a1_2 then
                    local v2 = selectedCategoryIds
                    v1 = Cryo.List.filter(
                        v2,
                        function(a1_2) -- Line: 89; upvalues: a1 (upval)
                            return a1_2 ~= a1
                        end
                    )
                else
                    v1 = Cryo.List.join(
                        selectedCategoryIds,
                        {a1}
                    )
                end

                onOptionSelected(v1)
            end
        end,
        v3
    )

    for i, v in ipairs(category.options) do
        v1 = "Checkbox" .. i
        v2[v1] = (React.createElement(
            Checkbox,
            {
                label = v.label,
                isChecked = Cryo.List.find(selectedCategoryIds, v.id) ~= nil,
                onActivated = v4(v.id),
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(1, 0, 0, 0),
        },
        v2
    )
end

local function getTextLength(a1) -- Line: 119; types: a1: string
    if utf8.len(a1) then
        return (utf8.len(utf8.nfcnormalize(a1)))
    end

    return (string.len(a1))
end

local u209 = ArgCheck.wrap(
    t.interface({
        closeCentralOverlayThunk = t.callback,
        universeId = t.string,
        playerFeedbackMetadata = t.strictInterface({
            rootPlaceId = t.string,
            canSubmitReview = t.boolean,
            canSubmitComment = t.boolean,
            categoryType = t.string,
            category = t.interface({
                type = t.string,
                label = t.string,
                allows_multiple_selections = t.boolean,
                options = t.array(
                    t.interface({id = t.string, label = t.string})
                ),
            }),
            comment = t.interface({
                label = t.string,
                placeholder_text = t.string,
                minimum_length = t.number,
                maximum_length = t.number,
            }),
            metadata = t.interface({
                disclaimer_label = t.string,
                submit_button_label = t.string,
                form_title_label = t.string,
            }),
        }),
        onSubmitted = t.optional(t.callback),
    })
)

return function(a1)
    -- Line: 155
    -- upvalues: u209 (val), useStyle (val), useDispatch (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: AppEventIngestService (val), useSelector (val), useState (val), React (val)
    -- upvalues: GetFFlagEdpPlayerFeedbackCommentsOnly (val), useLocalization (val), useEffect (val)
    -- upvalues: PlayerFeedbackEvents (val), SubmitGamePlayerFeedback (val), SetCurrentToastMessage (val)
    -- upvalues: SetNetworkingErrorToast (val), OpenDynamicAbuseReport (val), AbuseVector (val)
    -- upvalues: FFlagAddThumbnailSelectorReport (val), u157 (val), CloseCentralOverlay (val), AppPage (val)
    -- upvalues: UrlBuilder (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: UserInputService (val), PartialPageModal (val), VerticalScrollView (val), normalizeFontFace (val)
    -- upvalues: CategoryCheckboxes (val), ButtonStack (val), ButtonType (val), FFlagEnableAbuseReportRevampFlow (val)
    -- upvalues: u147 (val)
    -- types: a1: table
    local v1, v2
    assert((u209(a1)))

    local v3 = useStyle()
    local u9 = useDispatch()
    local u12 = useRoactService(RoactNetworking)
    local u15 = useRoactService(AppEventIngestService)
    local Tokens = v3.Tokens
    local v4 = useSelector(function(a1) -- Line: 164
        return a1.ScreenSize
    end)
    local v5 = useSelector(function(a1) -- Line: 167
        local GlobalGuiInset = a1.GlobalGuiInset
        return GlobalGuiInset and GlobalGuiInset.bottom or 0
    end)
    local v6, u26 = useState(false)
    local u29, u30 = useState(0)
    local v7 = v6 and -u29 + v5 or 0
    local v8 = if not v6 then 48 else 0
    local v9, u41 = useState(0)
    local u45 = React.useRef(nil)
    local u49 = React.useRef(nil)
    local v10 = v4.Y - u29 - 48 - 48 - 48 - v8
    local playerFeedbackMetadata = a1.playerFeedbackMetadata
    local categoryType = playerFeedbackMetadata.categoryType
    local category = playerFeedbackMetadata.category
    local metadata = playerFeedbackMetadata.metadata
    local comment = playerFeedbackMetadata.comment
    local rootPlaceId = playerFeedbackMetadata.rootPlaceId
    local u74, u75 = useState("")
    local u84, u85 = useState(
        if not GetFFlagEdpPlayerFeedbackCommentsOnly() then {} else {"Other"}
    )
    local canSubmitComment = playerFeedbackMetadata.canSubmitComment and #u84 > 0
    local u94, u95 = useState(nil)
    local v11 = {
        abuseReportPromptText = "PlayerFeedbacks.VoteForm.Message.ReportAbuseInsteadLong",
        reportFlowPageTitle = "PlayerFeedbacks.VoteForm.Message.Action.Report",
        commentTooLongMessage = {"PlayerFeedbacks.VoteForm.Message.MaxLengthCharacters", count = comment.maximum_length},
    }
    local v12 = {"PlayerFeedbacks.VoteForm.Message.MinLengthCharacters", count = comment.minimum_length}
    v11.commentTooShortMessage = v12
    local u106 = useLocalization(v11)
    v11 = false

    if #u84 > 0 then
        v11 = u94 == nil
    end

    if GetFFlagEdpPlayerFeedbackCommentsOnly() then
        v12 = false

        if #u84 > 0 then
            v12 = false
            v1 = if not utf8.len(u74) then
                string.len(u74)
            else
                utf8.len(utf8.nfcnormalize(u74))

            if v1 > 0 then
                v12 = u94 == nil
            end
        end

        v11 = v12
        local u145, u146 = useState(false)
        v2 = {u49, u145}

        useEffect(
            function() -- Line: 215; upvalues: u145 (val), u49 (val), u146 (val)
                task.defer(function() -- Line: 217; upvalues: u145 (upval), u49 (upval), u146 (upval)
                    if not u145 and u49.current then
                        u146(true)
                        u49.current:CaptureFocus()
                    end
                end)
            end,
            v2
        )
    end

    local useCallback = React.useCallback
    local v13 = {a1.closeCentralOverlayThunk}
    local u178 = useCallback(
        function() -- Line: 226; upvalues: u9 (val), a1 (val)
            u9(a1.closeCentralOverlayThunk())
        end,
        v13
    )
    local v14 = {u178, categoryType, rootPlaceId, u15}
    v1 = React.useCallback(
        function()
            -- Line: 230
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), u178 (val)
            PlayerFeedbackEvents.DismissPlayerFeedbackFormModal(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )

            u178()
        end,
        v14
    )
    v13 = React.useCallback(
        function(a1)
            -- Line: 235
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), u85 (val)
            PlayerFeedbackEvents.TogglePlayerFeedbackFormModalReason(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )

            u85(a1)
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v15 = {
        u12,
        u15,
        comment.maximum_length,
        comment.minimum_length,
        u106.commentTooShortMessage,
        u106.commentTooLongMessage,
        rootPlaceId,
        categoryType,
        u84,
        u74,
        a1.onSubmitted,
        u178,
    }
    v14 = useCallback_4(
        function()
            -- Line: 245
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), u84 (val)
            -- upvalues: GetFFlagEdpPlayerFeedbackCommentsOnly (upval), u74 (val), u95 (val), u106 (val), comment (val)
            -- upvalues: u9 (val), SubmitGamePlayerFeedback (upval), u12 (val), SetCurrentToastMessage (upval), a1 (val)
            -- upvalues: u178 (val), SetNetworkingErrorToast (upval)
            PlayerFeedbackEvents.ClickPlayerFeedbackFormModalSubmit(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )

            if #u84 == 0 then
                return
            end

            if GetFFlagEdpPlayerFeedbackCommentsOnly()
                and (if not utf8.len(u74) then
                    string.len(u74)
                else
                    utf8.len(utf8.nfcnormalize(u74)))
                    == 0 then
                PlayerFeedbackEvents.SubmitPlayerFeedbackFailCommentValidation(
                    u15,
                    rootPlaceId,
                    {value = "CommentTooShort", categoryType = categoryType}
                )

                u95(u106.commentTooShortMessage)

                return
            end

            if 0
                    < (if not utf8.len(u74) then
                        string.len(u74)
                    else
                        utf8.len(utf8.nfcnormalize(u74)))
                and (if not utf8.len(u74) then
                    string.len(u74)
                else
                    utf8.len(utf8.nfcnormalize(u74)))
                    < comment.minimum_length then
                PlayerFeedbackEvents.SubmitPlayerFeedbackFailCommentValidation(
                    u15,
                    rootPlaceId,
                    {value = "CommentTooShort", categoryType = categoryType}
                )

                u95(u106.commentTooShortMessage)

                return
            end

            if not (comment.maximum_length
                < (if not utf8.len(u74) then
                    string.len(u74)
                else
                    utf8.len(utf8.nfcnormalize(u74)))) then
                (u9((SubmitGamePlayerFeedback.Post(u12, rootPlaceId, categoryType, u84, u74)))):andThen(
                    function(a1_2)
                        -- Line: 285
                        -- upvalues: u9 (upval), SetCurrentToastMessage (upval), a1 (upval), u178 (upval)
                        u9(
                            SetCurrentToastMessage({toastMessage = "PlayerFeedbacks.VoteForm.Message.SubmitSuccess"})
                        )

                        if a1.onSubmitted then
                            a1.onSubmitted()
                        end

                        u178()
                    end,
                    function(a1) -- Line: 293; upvalues: u9 (upval), SetNetworkingErrorToast (upval)
                        u9(SetNetworkingErrorToast(a1))
                    end
                )
                return
            end

            PlayerFeedbackEvents.SubmitPlayerFeedbackFailCommentValidation(
                u15,
                rootPlaceId,
                {value = "CommentTooLong", categoryType = categoryType}
            )

            u95(u106.commentTooLongMessage)
        end,
        v15
    )
    local v16 = {u15, rootPlaceId, categoryType}

    useEffect(
        function()
            -- Line: 313
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val)
            PlayerFeedbackEvents.PlayerFeedbackFormModalMounted(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )
        end,
        v16
    )

    v16 = {u15, rootPlaceId, categoryType}
    v2 = React.useCallback(
        function()
            -- Line: 317
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val)
            PlayerFeedbackEvents.FocusPlayerFeedbackFormModalComment(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )
        end,
        v16
    )
    local v17 = {u15, rootPlaceId, categoryType, rootPlaceId}
    v15 = React.useCallback(
        function()
            -- Line: 325
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), u9 (val)
            -- upvalues: OpenDynamicAbuseReport (upval), AbuseVector (upval), FFlagAddThumbnailSelectorReport (upval)
            -- upvalues: u157 (upval), a1 (val), CloseCentralOverlay (upval)
            local v1 = {categoryType = categoryType}
            PlayerFeedbackEvents.ClickPlayerFeedbackFormAbuseReportPrompt(u15, rootPlaceId, v1)

            local v2 = u9
            local v3 = {abuseVector = AbuseVector.Place, targetId = rootPlaceId}
            v3.custom = if not FFlagAddThumbnailSelectorReport or not u157 then
                nil
            else
                {universeId = a1.universeId}

            function v3.onClose() -- Line: 339; upvalues: u9 (upval), CloseCentralOverlay (upval)
                u9(CloseCentralOverlay())
            end

            v2(OpenDynamicAbuseReport(v3))
        end,
        v17
    )
    local v18 = {u15, rootPlaceId, categoryType, u178}
    v16 = React.useCallback(
        function()
            -- Line: 345
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), AppPage (upval)
            -- upvalues: UrlBuilder (upval), u106 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u9 (val), NavigateDown (upval), u178 (val)
            PlayerFeedbackEvents.ClickPlayerFeedbackFormAbuseReportPrompt(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = UrlBuilder.game.report({placeId = rootPlaceId}),
                extraProps = {title = u106.reportFlowPageTitle},
            }

            if not FFlagSignalsNavP3Dispatch then
                u9(NavigateDown(v1))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            end

            u178()
        end,
        v18
    )
    local v19 = {u15, rootPlaceId, categoryType, u178}
    v17 = React.useCallback(
        function()
            -- Line: 367
            -- upvalues: PlayerFeedbackEvents (upval), u15 (val), rootPlaceId (val), categoryType (val), AppPage (upval)
            -- upvalues: UrlBuilder (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u9 (val)
            -- upvalues: NavigateDown (upval), u178 (val)
            PlayerFeedbackEvents.ClickPlayerFeedbackFormModalDisclaimer(
                u15,
                rootPlaceId,
                {categoryType = categoryType}
            )

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = UrlBuilder.static.about.terms(),
            }

            if not FFlagSignalsNavP3Dispatch then
                u9(NavigateDown(v1))
            else
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            end

            u178()
        end,
        v19
    )
    local useCallback_9 = React.useCallback
    local v20 = {u94, comment.minimum_length, comment.maximum_length}
    v18 = useCallback_9(
        function(a1) -- Line: 385; upvalues: u75 (val), comment (val), u94 (val), u95 (val); types: a1: userdata
            local Text = a1.Text
            u75(Text)

            local v1 = if not utf8.len(Text) then
                string.len(Text)
            else
                utf8.len(utf8.nfcnormalize(Text))
            local v2 = true

            if v1 ~= 0 then
                v2 = false

                if comment.minimum_length <= v1 then
                    v2 = v1 <= comment.maximum_length
                end
            end

            if u94 and v2 then
                u95(nil)
            end
        end,
        v20
    )
    local v21 = {u45, u29}

    useEffect(
        function() -- Line: 397; upvalues: u45 (val), u29 (val)
            if u45 and u45.current and u29 ~= 0 then
                u45.current.CanvasPosition = Vector2.new(0, u45.current.AbsoluteCanvasSize.Y)
            end
        end,
        v21
    )

    useEffect(
        function() -- Line: 405; upvalues: UserInputService (upval), u26 (val), u30 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 408
                -- upvalues: u26 (upval), UserInputService (upval), u30 (upval)
                u26(UserInputService.OnScreenKeyboardVisible)
                u30(UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0)
            end)
            return function() -- Line: 415; upvalues: u8 (ref)
                if u8 then
                    u8:Disconnect()
                end

                u8 = nil
            end
        end,
        {}
    )

    local createElement = React.createElement
    v21 = {marginSize = 0, title = metadata.form_title_label, screenSize = v4, onCloseClicked = v1}
    v21.position = v6 and UDim2.new(0.5, 0, 1, v7) or nil
    v21.anchorPoint = v6 and Vector2.new(0.5, 1) or nil
    local v22 = {}
    local createElement_2 = React.createElement
    local v23 = {
        useAutomaticCanvasSize = true,
        size = UDim2.new(1, 0, 0, (math.min(v9 + 25, v10))),
        canvasSizeY = UDim.new(),
        elasticBehavior = Enum.ElasticBehavior.Never,
        scrollingFrameRef = u45,
        ref = u45,
    }
    local v24 = {}
    local createElement_3 = React.createElement
    local v25 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0, 16),
    }

    v25[React.Change.AbsoluteContentSize] = function(a1) -- Line: 449; upvalues: u41 (val)
        u41(a1.AbsoluteContentSize.Y)
    end

    v24.UIListLayout = createElement_3("UIListLayout", v25)
    v24.ContentPadding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 24),
            PaddingLeft = UDim.new(0, 24),
            PaddingRight = UDim.new(0, 24),
        }
    )
    v24.CheckboxesLabel = React.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 0,
            Text = category.label,
            TextSize = v3.Font.BaseSize,
            TextColor3 = Tokens.Color.Content.Emphasis.Color3,
            TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
            FontFace = normalizeFontFace(Tokens.Typography.TitleLarge.Font),
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        }
    )
    v24.CategoryCheckboxes = if not GetFFlagEdpPlayerFeedbackCommentsOnly() then
        React.createElement(
            CategoryCheckboxes,
            {
                layoutOrder = 1,
                category = category,
                selectedCategoryIds = u84,
                onOptionSelected = v13,
            }
        )
    else
        nil
    v24.CommmentLabel = if not GetFFlagEdpPlayerFeedbackCommentsOnly() then
        canSubmitComment
            and React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Text = comment.label,
                    TextSize = v3.Font.BaseSize,
                    TextColor3 = Tokens.Color.Content.Emphasis.Color3,
                    TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
                    FontFace = normalizeFontFace(Tokens.Typography.TitleLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                }
            )
    else
        nil
    v24.Commment = canSubmitComment
        and React.createElement(
            "Frame",
            {
                BorderSizePixel = 1,
                LayoutOrder = 3,
                BackgroundColor3 = Tokens.Color.Surface.Surface_200.Color3,
                BackgroundTransparency = Tokens.Color.Surface.Surface_200.Transparency,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, Tokens.Radius.Small)}
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 8),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8),
                        PaddingRight = UDim.new(0, 8),
                    }
                ),
                TextBox = React.createElement(
                    "TextBox",
                    {
                        Text = u74,
                        PlaceholderText = comment.placeholder_text,
                        PlaceholderColor3 = v3.Theme.TextMuted.Color,
                        Size = UDim2.new(1, 0, 0, 100),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        ClearTextOnFocus = false,
                        MultiLine = true,
                        TextWrapped = true,
                        ClipsDescendants = true,
                        OverlayNativeInput = true,
                        TextColor3 = Tokens.Color.Content.Emphasis.Color3,
                        TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
                        BackgroundColor3 = Tokens.Color.Surface.Surface_200.Color3,
                        BackgroundTransparency = Tokens.Color.Surface.Surface_200.Transparency,
                        FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font),
                        TextSize = Tokens.Typography.BodyLarge.FontSize,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BorderSizePixel = 0,
                        ref = u49,
                        [React.Change.Text] = v18,
                        [React.Event.Focused] = v2,
                    }
                ),
            }
        )
    v24.HelperText = if not canSubmitComment or u94 == nil then
        nil
    else
        React.createElement(
            "TextLabel",
            {
                TextWrapped = true,
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                Text = u94,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextColor3 = v3.Theme.Alert.Color,
                FontFace = normalizeFontFace(Tokens.Typography.CaptionSmall.Font),
                TextSize = Tokens.Typography.CaptionLarge.FontSize,
                LineHeight = Tokens.Typography.CaptionSmall.LineHeight,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
        )
    v24.Buttons = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        },
        {
            ButtonStack = React.createElement(
                ButtonStack,
                {
                    buttons = {
                        {
                            buttonType = ButtonType.PrimaryContextual,
                            props = {
                                onActivated = v14,
                                isDisabled = v11 == false,
                                text = metadata.submit_button_label,
                            },
                        },
                    },
                }
            ),
        }
    )
    local createElement_15 = React.createElement
    v25 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        FontFace = normalizeFontFace(Tokens.Typography.CaptionLarge.Font),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Text = metadata.disclaimer_label,
        [React.Event.Activated] = v17,
        ["RichText"] = true,
        ["TextSize"] = Tokens.Typography.CaptionLarge.FontSize,
        ["TextColor3"] = v3.Theme.TextMuted.Color,
        ["TextTransparency"] = v3.Theme.TextMuted.Transparency,
        ["LineHeight"] = Tokens.LineHeight.LineHeight_140,
        ["LayoutOrder"] = 6,
    }
    v24.DisclaimerText = createElement_15("TextButton", v25)
    local v26 = false

    if categoryType == "Downvote" then
        local createElement_16 = React.createElement
        v25 = {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
            Text = u106.abuseReportPromptText,
        }
        local v27 = if not FFlagEnableAbuseReportRevampFlow then v16 else if not u147 then v16 else v15
        v25[React.Event.Activated] = v27
        v25.RichText = true
        v25.TextSize = Tokens.Typography.CaptionLarge.FontSize
        v25.TextColor3 = v3.Theme.TextMuted.Color
        v25.TextTransparency = v3.Theme.TextMuted.Transparency
        v25.FontFace = normalizeFontFace(Tokens.Typography.BodyLarge.Font)
        v25.LineHeight = Tokens.LineHeight.LineHeight_140
        v25.LayoutOrder = 7
        v26 = createElement_16("TextButton", v25)
    end

    v24.AbuseReportPromptText = v26
    v22.Content = createElement_2(VerticalScrollView, v23, v24)

    return createElement(PartialPageModal, v21, v22)
end