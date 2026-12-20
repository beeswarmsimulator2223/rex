-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.ModalConfiguration
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
require(Parent.AppChatNetworking)

local v1 = {
    default = {
        modal_variant = "none",
        modal_layout = {id = "", seen_record_action = "none", dismissed_record_action = "none"},
    },
}
local modal_layout = v1.default.modal_layout
v1.defaultChatLandingModal = {modal_variant = "none", modal_layout = modal_layout}
v1.defaultConversationTopModal = {modal_variant = "none", modal_layout = modal_layout}
v1.defaultConversationOverlay = {modal_variant = "none", modal_layout = modal_layout}
v1.defaultConversationBottomModal = {modal_variant = "none", modal_layout = modal_layout}
v1.defaultPendingStateModal = {modal_variant = "none", modal_layout = modal_layout}

return v1