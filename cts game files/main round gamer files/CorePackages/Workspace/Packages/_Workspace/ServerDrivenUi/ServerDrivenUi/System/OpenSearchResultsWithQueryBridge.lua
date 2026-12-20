-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.OpenSearchResultsWithQueryBridge
-- Decompile time: 6.00 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local FFlagLuaAppSduiSearchAutocomplete = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocomplete
local u15 = Signal.new()
local u16 = {}

return {
    run = function(a1, a2, a3, a4)
        -- Line: 33
        -- upvalues: FFlagLuaAppSduiSearchAutocomplete (val), u16 (val), u15 (val)
        -- types: a1: string, a2: string, a3: boolean?, a4: string?
        if not FFlagLuaAppSduiSearchAutocomplete then
            u15:fire(a1, a2)
            return
        end

        if a3 and a4 then
            for i = #u16, 1, -1 do
                if u16[i].confirmSearch(a1, a4) then
                    return
                end
            end
        end

        u15:fire(a1, a2, a3 == true, a4)
    end,
    connect = function(a1) -- Line: 48; upvalues: u15 (val); types: a1: function
        return u15:connect(a1)
    end,
    connectAutocompleteHost = if not FFlagLuaAppSduiSearchAutocomplete then
        nil
    else
        function(a1, a2) -- Line: 52; upvalues: u16 (val); types: a1: function, a2: function?
            local u2 = {confirmSearch = a1, suggestionClicked = a2}
            table.insert(u16, u2)

            return {
                disconnect = function(a1) -- Line: 59; upvalues: u16 (upval), u2 (val)
                    local v1 = table.find(u16, u2)

                    if v1 then
                        table.remove(u16, v1)
                    end
                end,
            }
        end,
    runSuggestionClicked = if not FFlagLuaAppSduiSearchAutocomplete then
        nil
    else
        function(a1, a2, a3, a4)
            -- Line: 68
            -- upvalues: u16 (val)
            -- types: a1: string, a2: string, a3: string, a4: number
            local suggestionClicked
            local v1, v2, v3, v4 = a1, a2, a3, a4

            for i = #u16, 1, -1 do
                suggestionClicked = u16[i].suggestionClicked

                if suggestionClicked and suggestionClicked(v1, v2, v3, v4) then
                    return
                end
            end
        end,
}