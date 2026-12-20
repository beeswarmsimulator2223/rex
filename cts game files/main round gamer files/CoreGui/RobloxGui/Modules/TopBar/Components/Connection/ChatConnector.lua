-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Connection.ChatConnector
-- Decompile time: 2.86 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Parent = script.Parent.Parent.Parent

if require(Parent.Flags.FFlagTopBarDeprecateChatRodux) then
    return nil
end

local UpdateChatVisible = require(Parent.Actions.UpdateChatVisible)
local UpdateChatMessages = require(Parent.Actions.UpdateChatMessages)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local GameSettings = UserSettings().GameSettings
local v1 = Roact.PureComponent:extend("ChatConnector")
v1.validateProps = t.strictInterface({
    isSmallTouchScreen = t.boolean,
    updateChatVisible = t.callback,
    updateChatMessages = t.callback,
})

function v1.didMount(a1) -- Line: 35; upvalues: GameSettings (val), ChatSelector (val)
    local ChatVisible = GameSettings.ChatVisible

    if a1.props.isSmallTouchScreen then
        ChatVisible = false
    end

    ChatSelector:SetVisible(ChatVisible)
    a1.props.updateChatMessages(ChatSelector:GetMessageCount())
    a1.props.updateChatVisible(ChatSelector:GetVisibility())

    a1.chatVisibleConnection = ChatSelector.VisibilityStateChanged:connect(function(a1_2)
        -- Line: 45
        -- upvalues: a1 (val)
        a1.props.updateChatVisible(a1_2)
    end)
    a1.chatMessagesConnection = ChatSelector.MessagesChanged:connect(function(a1_2) -- Line: 49; upvalues: a1 (val)
        a1.props.updateChatMessages(a1_2)
    end)
end

function v1.render(a1) -- Line: 54
    return nil
end

function v1.willUnmount(a1) -- Line: 58
    a1.chatVisibleConnection:disconnect()
    a1.chatMessagesConnection:disconnect()
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 63
        return {isSmallTouchScreen = a1.displayOptions.isSmallTouchDevice}
    end,
    function(a1) -- Line: 69; upvalues: UpdateChatVisible (val), UpdateChatMessages (val)
        return {
            updateChatVisible = function(a1_2) -- Line: 71; upvalues: a1 (val), UpdateChatVisible (upval)
                return a1(UpdateChatVisible(a1_2))
            end,
            updateChatMessages = function(a1_2) -- Line: 75; upvalues: a1 (val), UpdateChatMessages (upval)
                return a1(UpdateChatMessages(a1_2))
            end,
        }
    end
)(v1)