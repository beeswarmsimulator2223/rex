-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.EditChatGroupNameDialog.EditChatGroupNameDialogContainer
-- Decompile time: 10.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SocialLibraries = require(AppChat.SocialLibraries)
local memo = React.memo
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useState = React.useState
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(Parent.ReactFocusNavigation)

local AppChatNetworking = require(Parent.AppChatNetworking)
local ResponseStatus = AppChatNetworking.Constants.ResponseStatus
local ResponseIndicator = SocialLibraries.Components.ResponseIndicator
local EditChatGroupNameDialog = require(script.Parent.EditChatGroupNameDialog)
local InputDialogContainer = require(AppChat.Components.Common.InputDialog.InputDialogContainer)
local FFlagAppChatFoundationGroupNameDialog = require(AppChat.Flags.FFlagAppChatFoundationGroupNameDialog)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local Logger = require(AppChat.Logger)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)

local function logRenameError(a1)
    -- Line: 42
    -- upvalues: FFlagAppChatFoundationGroupNameDialog (val), Logger (val)
    -- types: a1: string
    if FFlagAppChatFoundationGroupNameDialog then
        Logger:error(a1)
        return
    end

    Logger.error(a1)
end

local u80 = {}

function u80.Success() -- Line: 58
    return {visible = false, isLoading = false}
end

function u80.Moderated() -- Line: 67; upvalues: GetFFlagIsSquadEnabled (val)
    return {
        visible = true,
        isLoading = false,
        warningTextKey = if not GetFFlagIsSquadEnabled() then
            "Feature.Chat.Response.ChatNameFullyModerated"
        else
            "Feature.Chat.Response.ChatNameFullyModerated.V2",
    }
end

function u80.Default(a1, a2) -- Line: 76; upvalues: GetFFlagIsSquadEnabled (val)
    return {
        visible = true,
        isLoading = false,
        warningTextKey = {
            if not GetFFlagIsSquadEnabled() then
                "Feature.Chat.Message.FailedToRenameConversation"
            else
                "Feature.Chat.Message.FailedToRenameConversation.V2",
            EXISTING_NAME = a1,
            NEW_NAME = a2,
        },
    }
end

function u80.Waiting() -- Line: 89
    return {visible = true, isLoading = true}
end

local u85 = {cancelTitleKey = "Feature.Chat.Action.Cancel", confirmationTitleKey = "Feature.Chat.Action.Save"}

function u85.onModalClose() -- Line: 108
end

u85.titleKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Label.ChatGroupName"
else
    "Feature.Chat.Label.GroupName"
u85.placeholderTextKey = if not GetFFlagIsSquadEnabled() then
    "Feature.Chat.Description.NameGroupChat"
else
    "Feature.Chat.Description.NameGroup"

function EditChatGroupNameDialogContainer(a1)
    -- Line: 119
    -- upvalues: Cryo (val), u85 (val), useState (val), useDispatch (val), useCallback (val), AppChatNetworking (val)
    -- upvalues: useSelector (val), FFlagAppChatFoundationGroupNameDialog (val), Logger (val), u80 (val)
    -- upvalues: ResponseStatus (val), GetFFlagIsSquadEnabled (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useLocalization (val), InputDialogContainer (val), ResponseIndicator (val)
    -- upvalues: EditChatGroupNameDialog (val), AppFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u85, a1)
    local v1, u10 = useState({visible = true, isLoading = false})
    local u12 = useDispatch()
    local v2 = {u12}
    local u17 = useCallback(
        function(a1, a2) -- Line: 127; upvalues: u12 (val), AppChatNetworking (upval)
            return u12(AppChatNetworking.rodux.UpdateConversationTitle.API(a1, a2))
        end,
        v2
    )
    local u20 = useSelector(function(a1) -- Line: 131; upvalues: u6 (val)
        local v1 = a1.ChatAppReducer.Conversations[u6.conversationId]
        local title = ""

        if v1 and not v1.isDefaultTitle then
            title = v1.title
        end

        return title
    end)
    local v3 = {u6.conversationId, u20}
    v2 = useCallback(
        function(a1)
            -- Line: 146
            -- upvalues: u6 (val), u10 (val), u17 (val), FFlagAppChatFoundationGroupNameDialog (upval), Logger (upval)
            -- upvalues: u80 (upval), u20 (val), ResponseStatus (upval), GetFFlagIsSquadEnabled (upval)
            if u6.conversationId then
                u10({visible = true, isLoading = true})

                ;((u17(u6.conversationId, a1.InputBox)):andThen(function(a1_2)
                    -- Line: 150
                    -- upvalues: FFlagAppChatFoundationGroupNameDialog (upval), Logger (upval), u10 (upval), u80 (upval)
                    -- upvalues: u20 (upval), a1 (val), ResponseStatus (upval), u6 (upval)
                    -- upvalues: GetFFlagIsSquadEnabled (upval)
                    if a1_2
                        and a1_2.responseBody
                        and a1_2.responseBody.conversations
                        and a1_2.responseBody.conversations[1] then
                        if a1_2.responseBody.conversations[1].status == ResponseStatus.SUCCESS then
                            u10({visible = false, isLoading = false})
                            u6.onModalClose()

                            return
                        end

                        if a1_2.responseBody
                            and a1_2.responseBody.conversations[1].status
                                == ResponseStatus.MODERATED then
                            if not FFlagAppChatFoundationGroupNameDialog then
                                Logger.error("Conversation rename was moderated.")
                            else
                                Logger:error("Conversation rename was moderated.")
                            end

                            u10({
                                visible = true,
                                isLoading = false,
                                warningTextKey = if not GetFFlagIsSquadEnabled() then
                                    "Feature.Chat.Response.ChatNameFullyModerated"
                                else
                                    "Feature.Chat.Response.ChatNameFullyModerated.V2",
                            })

                            return
                        end

                        if not FFlagAppChatFoundationGroupNameDialog then
                            Logger.error("Conversation rename request failed.")
                        else
                            Logger:error("Conversation rename request failed.")
                        end

                        u10((u80.Default(u20, a1.InputBox)))

                        return
                    end

                    if not FFlagAppChatFoundationGroupNameDialog then
                        Logger.error("Conversation rename response is invalid.")
                    else
                        Logger:error("Conversation rename response is invalid.")
                    end

                    u10((u80.Default(u20, a1.InputBox)))
                end)):catch(function(a1_2) -- Line: 173; upvalues: u10 (upval), u80 (upval), u20 (upval), a1 (val)
                    u10((u80.Default(u20, a1.InputBox)))
                end)
            end

            return true
        end,
        v3
    )
    local useMemo = React.useMemo
    local v4 = {u6.onModalClose}
    local v5 = useMemo(
        function() -- Line: 181; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u6 (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 185; upvalues: u6 (upval)
                    u6.onModalClose()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v4
    )
    v3 = useLocalization({
        titleText = u6.titleKey,
        placeholderText = u6.placeholderTextKey,
        cancelText = u6.cancelTitleKey,
        confirmText = u6.confirmationTitleKey,
        warningText = v1.warningTextKey,
    })

    if FFlagAppChatFoundationGroupNameDialog then
        if not v1.visible then
            return nil
        end

        return React.createElement(
            InputDialogContainer,
            {
                maxCharacters = 150,
                maxUtf16Units = 300,
                titleText = v3.titleText,
                placeholderText = v3.placeholderText,
                cancelText = v3.cancelText,
                confirmText = v3.confirmText,
                warningText = v3.warningText,
                inputText = u20,
                isLoading = v1.isLoading,
                onActivated = v2,
                onModalClose = u6.onModalClose,
            }
        )
    end

    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v6 = {}
    local isLoading = v1.isLoading
        and React.createElement(
            ResponseIndicator,
            {soakAreaTransparency = 0.8, soakAreaColor3 = Color3.fromRGB(25, 25, 25)}
        )
    v6.responseIndicator = isLoading
    local visible = v1.visible
        and React.createElement(
            EditChatGroupNameDialog,
            Cryo.Dictionary.join(
                u6,
                v3,
                {onActivated = v2, inputText = u20, conversationTitle = u20}
            )
        )
    v6.dialog = visible

    return React.createElement(
        AppFocusRoot,
        {
            isIsolated = true,
            isAutoFocusRoot = true,
            isFocusable = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            customEventHandlers = v5,
        },
        (createElement_2(Fragment, nil, v6))
    )
end

return memo(EditChatGroupNameDialogContainer)