-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.rodux.RecordModalSequenceResponse
-- Decompile time: 1.20 ms

local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Packages = script:FindFirstAncestor("Packages")
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

require(AppChatNetworking.responses.SharedTypes)

local u26 = (require(Packages.Loggers)).Logger:new(script.Name)

return (require(script.Parent.RoduxNetworking)).POST(
    script.Name,
    function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 11
        -- upvalues: u26 (val), CHAT_PLATFORM_BASE_URL (val)
        -- types: a3: string, a4: string, a5: string
        if a6 and a7 then
            u26:warn("Both conversation ID and friend ID provided to RecordModalSequenceResponse.")
        end

        return ((a1(CHAT_PLATFORM_BASE_URL):path("v1")):path("record-modal-sequence-response")):body({
            action_type = a2,
            modal_sequence = a3,
            modal_id = a4,
            modal_variant = a5,
            conversation_id = a6,
            friend_id = a7,
        })
    end
)