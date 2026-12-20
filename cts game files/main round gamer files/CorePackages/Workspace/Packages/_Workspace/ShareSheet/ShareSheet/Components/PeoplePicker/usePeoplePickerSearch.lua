-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.usePeoplePickerSearch
-- Decompile time: 1.95 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local React = require(Parent.React)
local u14 = game:DefineFastInt("ShareSheetPeoplePickerSearchDebounceMs", 250)

return function() -- Line: 15; upvalues: React (val), u14 (val)
    local u3, u4 = React.useState("")
    local u8, u9 = React.useState("")
    local v1 = {u8, u3}

    React.useEffect(
        function() -- Line: 19; upvalues: u3 (val), u8 (val), u14 (upval), u9 (val)
            if u3 == u8 then
                return
            end

            local u2 = false
            local u7 = task.delay(
                u14 / 1000,
                function() -- Line: 25; upvalues: u2 (ref), u9 (upval), u3 (upval)
                    if not u2 then
                        u9(u3)
                    end
                end
            )

            return function() -- Line: 30; upvalues: u2 (ref), u7 (val)
                u2 = true
                pcall(task.cancel, u7)
            end
        end,
        v1
    )

    return {
        debouncedQuery = u8,
        query = u3,
        reset = React.useCallback(
            function() -- Line: 36; upvalues: u4 (val), u9 (val)
                u4("")
                u9("")
            end,
            {}
        ),
        setQuery = u4,
    }
end