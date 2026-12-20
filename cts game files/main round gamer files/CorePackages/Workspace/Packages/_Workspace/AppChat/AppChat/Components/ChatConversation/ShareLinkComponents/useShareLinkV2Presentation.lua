-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.useShareLinkV2Presentation
-- Decompile time: 5.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local GetShareLinkV2Store = require(AppChat.Stores.GetShareLinkV2Store)

require(script.Parent.ShareLinkV2Presentation)

local getShareLinkV2Presentation = require(script.Parent.getShareLinkV2Presentation)
local u35 = Signals.createSignal(nil)
local u39 = Signals.createSignal(DataHydration.DataStatus.NotReady)

return function(a1)
    -- Line: 18
    -- upvalues: GetShareLinkV2Store (val), React (val), useSignalState (val), u35 (val), u39 (val)
    -- upvalues: getShareLinkV2Presentation (val)
    -- types: a1: string?
    local u3 = GetShareLinkV2Store(false)
    local v1 = {u3, a1 or ""}
    local v2 = React.useMemo(
        function() -- Line: 20; upvalues: a1 (val), u3 (val)
            if a1 then
                return (u3.getAndFetchClassification(a1))
            end

            return nil
        end,
        v1
    )
    local v3 = useSignalState(if not v2 then u35 else v2.data)
    v1 = useSignalState(if not v2 then u39 else v2.status)

    if v2 == nil then
        return nil
    end

    return getShareLinkV2Presentation(v3, v1)
end