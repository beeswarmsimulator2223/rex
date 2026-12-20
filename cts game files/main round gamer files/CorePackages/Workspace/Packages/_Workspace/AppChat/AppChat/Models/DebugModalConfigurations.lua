-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Models.DebugModalConfigurations
-- Decompile time: 1.91 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local AppChatNetworking = require(Parent.AppChatNetworking)

return {
    chatLandingAgeVerifiedTimedModal = function() -- Line: 8; upvalues: AppChatNetworking (val)
        return {
            modal_variant = AppChatNetworking.Constants.ChatLandingModalVariant.ChatLandingAgeVerifiedCommsTimedModal,
            modal_layout = {
                id = "asdf",
                dismissible = true,
                seen_record_action = "none",
                dismiss_record_action = "none",
                dismissed_record_action = "none",
                header = {
                    text = "FAE Title",
                    additional_content = {
                        {
                            text = "14 days left",
                            type = AppChatNetworking.Constants.ModalContentType.Countdown,
                        },
                    },
                },
                body = {
                    text = "FAE debug Body",
                    additional_content = {
                        {
                            text = "Learn more",
                            type = AppChatNetworking.Constants.ModalContentType.Link,
                        },
                    },
                },
                buttons = {
                    {text = "Continue", action = {type = "open_fae_upsell"}},
                    {text = "View Details", action = {type = "open_fae_view_details"}},
                },
            },
        }
    end,
    faeUpsell = function() -- Line: 53; upvalues: AppChatNetworking (val)
        return {
            modal_variant = AppChatNetworking.Constants.ChatLandingModalVariant.AgeAssuranceUpsell,
            modal_layout = {
                id = "asdf",
                seen_record_action = "none",
                dismiss_record_action = "none",
                dismissed_record_action = "none",
                label = {text = "New"},
                header = {text = "FAE Title"},
                body = {
                    text = "FAE debug Body",
                    additional_content = {
                        {
                            text = "Learn more",
                            type = AppChatNetworking.Constants.ModalContentType.Link,
                        },
                    },
                },
                buttons = {{text = "Continue"}},
            },
        }
    end,
    conversationOverlay = function(a1) -- Line: 85
        return {
            modal_variant = a1,
            modal_layout = {
                id = "asdf",
                seen_record_action = "none",
                dismiss_record_action = "none",
                dismissed_record_action = "none",
            },
        }
    end,
    conversationTopModal = function(a1) -- Line: 99
        return {
            modal_variant = a1,
            modal_layout = {
                id = "",
                seen_record_action = "none",
                dismiss_record_action = "none",
                dismissed_record_action = "none",
                body = {text = "Add Trusted Connection"},
                buttons = {{text = "Add"}},
            },
        }
    end,
}