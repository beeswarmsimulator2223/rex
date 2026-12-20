-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsSyncWarningMessage.useIsVisibleContactsSyncWarningMessage
-- Decompile time: 1.60 ms

local Parent = (script:FindFirstAncestor("ContactImporter")).Parent
local React = require(Parent.React)
local ContactsSyncWarningCache = require(script.Parent.ContactsSyncWarningCache)
local u19 = game:DefineFastInt("ContactsSyncWarningImpressionsCountCap", 1)

local function isMessageHiddenInitState() -- Line: 9; upvalues: ContactsSyncWarningCache (val), u19 (val)
    local v1 = ContactsSyncWarningCache.getValue() or 0
    local v2 = true

    if not (v1 < 0) then
        v2 = u19 <= v1
    end

    return v2
end

return function() -- Line: 14; upvalues: React (val), isMessageHiddenInitState (val), ContactsSyncWarningCache (val)
    local u3 = React.useState(isMessageHiddenInitState)
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 18; upvalues: u3 (val), ContactsSyncWarningCache (upval)
            if not u3 then
                ContactsSyncWarningCache.incrementValue()
            end
        end,
        v1
    )

    return not u3
end