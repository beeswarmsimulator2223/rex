-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.useRecipientList
-- Decompile time: 2.73 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ListRecipientsStatus = require(script.Parent.ListRecipientsStatus)
local RecipientLists = require(script.Parent.RecipientLists)

require(ShareSheet.Types)
require(script.Parent.RecipientSource)

local u38 = {
    getResult = Signals.createSignal({isFetchingNextPage = false, recipients = {}, status = ListRecipientsStatus.Ready}),
}

function u38.refresh() -- Line: 24
end

function u38.loadMore(a1) -- Line: 25; types: a1: string
end

return function(a1, a2)
    -- Line: 29
    -- upvalues: React (val), RecipientLists (val), u38 (val), SignalsReact (val)
    -- types: a2: boolean
    local v1 = {a1, a2}
    local u8 = React.useMemo(
        function() -- Line: 33; upvalues: a2 (val), RecipientLists (upval), a1 (val), u38 (upval)
            if a2 then
                return (RecipientLists[a1]())
            end

            return u38
        end,
        v1
    )
    local v2 = SignalsReact.useSignalState(u8.getResult)
    local v3 = {u8}

    React.useEffect(
        function() -- Line: 38; upvalues: u8 (val)
            u8.refresh()
        end,
        v3
    )

    return v2, u8
end