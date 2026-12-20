-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.FullModalShareGameComponent
-- Decompile time: 3.33 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local useStyleSheet = require(CorePackages.Packages.Foundation).Hooks.useStyleSheet
local Modules = CoreGui.RobloxGui.Modules
local Parent = script.Parent
local GetFFlagExtraInviteModalStringValidation = require(Modules.Flags.GetFFlagExtraInviteModalStringValidation)
local FFlagFixPromptGameInviteUIButtonScaling = require(Modules.Flags.FFlagFixPromptGameInviteUIButtonScaling)
local ShareGameContainer = require(Parent.ShareGameContainer)
local ModalShareGamePageFrame = require(Parent.ModalShareGamePageFrame)
local LayoutProvider = require(Parent.LayoutProvider)
local InviteSingleUserContainer = require(Parent.InviteSingleUserContainer)
local LoadingModal = require(Parent.LoadingModal)

local function FoundationStyleLink() -- Line: 22; upvalues: useStyleSheet (val), Roact (val)
    return Roact.createElement(
        "StyleLink",
        {StyleSheet = useStyleSheet()}
    )
end

local v1 = Roact.PureComponent:extend("FullModalShareGameComponent")

function v1.render(a1)
    -- Line: 31
    -- upvalues: GetFFlagExtraInviteModalStringValidation (val), Roact (val), RoactRodux (val)
    -- upvalues: FFlagFixPromptGameInviteUIButtonScaling (val), FoundationStyleLink (val), LoadingModal (val)
    -- upvalues: LayoutProvider (val), ShareGameContainer (val), InviteSingleUserContainer (val)
    -- upvalues: ModalShareGamePageFrame (val)
    local isVisible = a1.props.isVisible
    local analytics = a1.props.analytics
    local onAfterClosePage = a1.props.onAfterClosePage
    local store = a1.props.store
    local promptMessage = a1.props.promptMessage
    local inviteUserId = a1.props.inviteUserId
    local inviteMessageId = a1.props.inviteMessageId
    local launchData = a1.props.launchData
    local isLoading = a1.props.isLoading
    local requestImpl = a1.props.requestImpl

    if GetFFlagExtraInviteModalStringValidation() and promptMessage then
        if not inviteUserId then
            promptMessage = promptMessage:gsub("\n", " ")
        end

        if promptMessage:gsub("%s", "") == "" then
            promptMessage = nil
        end
    end

    local createElement = Roact.createElement
    local StoreProvider = RoactRodux.StoreProvider
    local v1 = {}
    local createElement_2 = Roact.createElement
    local v2 = {
        AutoLocalize = false,
        DisplayOrder = -1,
        Enabled = isVisible,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v3 = {
        foundationStyleLink = if not FFlagFixPromptGameInviteUIButtonScaling then
            nil
        else
            Roact.createElement(FoundationStyleLink),
    }
    v3.loadingIndicator = isLoading and Roact.createElement(LoadingModal)
    v3.layoutProvider = not isLoading
        and Roact.createElement(
            LayoutProvider,
            nil,
            {
                ShareGameContainer = Roact.createElement(
                    ShareGameContainer,
                    {
                        analytics = analytics,
                        isVisible = isVisible,
                        skeletonComponent = if not inviteUserId then ModalShareGamePageFrame else InviteSingleUserContainer,
                        promptMessage = promptMessage,
                        inviteUserId = inviteUserId,
                        inviteMessageId = inviteMessageId,
                        launchData = launchData,
                        requestImpl = requestImpl,
                        onAfterClosePage = function() -- Line: 76; upvalues: store (val), onAfterClosePage (val)
                            local v1 = {}

                            for k, v in pairs(store:getState().Invites) do
                                table.insert(v1, k)
                            end

                            onAfterClosePage(v1)
                        end,
                    }
                ),
            }
        )
    v1.screenGui = createElement_2("ScreenGui", v2, v3)

    return createElement(
        StoreProvider,
        {store = store},
        v1
    )
end

return v1