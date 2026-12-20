-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.useRecipientSearch
-- Decompile time: 2.00 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(ShareSheet.Types)

local u20 = Signals.createSignal(nil)

return function(a1, a2) -- Line: 25; upvalues: React (val), SignalsReact (val), u20 (val); types: a2: string
    local v1 = {a1, a2}
    local u8 = React.useMemo(
        function() -- Line: 26; upvalues: a2 (val), a1 (val)
            if a2 ~= "" and a1.search ~= nil then
                return (a1.search(a2))
            end

            return nil
        end,
        v1
    )
    local v2 = SignalsReact.useSignalState(if not u8 then u20 else u8.getResult)
    local v3 = {u8}

    React.useEffect(
        function() -- Line: 31; upvalues: u8 (val)
            if u8 then
                u8.refresh()
            end
        end,
        v3
    )

    return {
        filterQuery = if not u8 then a2 else "",
        pageList = u8 or a1,
        result = if not u8 then nil else v2,
    }
end