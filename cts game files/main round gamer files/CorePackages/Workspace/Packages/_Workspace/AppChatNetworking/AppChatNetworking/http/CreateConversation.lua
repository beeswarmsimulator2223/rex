-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChatNetworking.AppChatNetworking.http.CreateConversation
-- Decompile time: 1.24 ms

local HttpService = game:GetService("HttpService")
local AppChatNetworking = script:FindFirstAncestor("AppChatNetworking")
local Parent = AppChatNetworking.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local default = require(AppChatNetworking.url.HttpRequest).default
local CHAT_PLATFORM_BASE_URL = require(AppChatNetworking.url.CHAT_PLATFORM_BASE_URL)

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: default (val), LuauPolyfill (val), HttpService (val), CHAT_PLATFORM_BASE_URL (val)
    -- types: a2: string, a3: table, a4: string?
    return (a1 or default)(
        ("%*/v1/create-conversations"):format(CHAT_PLATFORM_BASE_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                conversations = {
                    {
                        type = a2,
                        name = a4,
                        participant_user_ids = LuauPolyfill.Array.map(
                            a3,
                            function(a1) -- Line: 18
                                return (tonumber(a1))
                            end
                        ),
                    },
                },
            }),
        }
    )
end