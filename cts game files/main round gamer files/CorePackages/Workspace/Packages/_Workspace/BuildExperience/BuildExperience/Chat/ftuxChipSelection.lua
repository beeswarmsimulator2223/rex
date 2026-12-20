-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.ftuxChipSelection
-- Decompile time: 3.03 ms

local function trim(a1) -- Line: 12; types: a1: string
    return string.match(a1, "^%s*(.-)%s*$") or ""
end

return {
    create = function() -- Line: 16
        local u0 = {}
        local u1 = nil
        local u2 = false

        return {
            getResolvedPrompt = function() -- Line: 58; upvalues: u1 (ref)
                return u1
            end,
            reset = function() -- Line: 21; upvalues: u0 (ref), u1 (ref), u2 (ref)
                u0 = {}
                u1 = nil
                u2 = false
            end,
            addChip = function(a1, a2) -- Line: 28; upvalues: u0 (ref), u1 (ref), u2 (ref); types: a1: string, a2: string?
                if a2 ~= nil and (string.match(a2, "^%s*(.-)%s*$") or "") == "" then
                    u0 = {}
                    u1 = nil
                    u2 = false
                end

                if table.find(u0, a1) == nil then
                    table.insert(u0, a1)
                end
            end,
            setResolvedPrompt = function(a1, a2) -- Line: 38; upvalues: u2 (ref), u1 (ref); types: a1: string, a2: string?
                if a2 ~= nil and (string.match(a2, "^%s*(.-)%s*$") or "") ~= "" then
                    local v1 = u2

                    if not v1 then
                        v1 = true

                        if u1 ~= nil then
                            v1 = (string.match(a2, "^%s*(.-)%s*$") or "")
                                ~= (string.match(u1, "^%s*(.-)%s*$") or "")
                        end
                    end

                    u2 = v1
                end

                u1 = a1
            end,
            snapshot = function(a1) -- Line: 46; upvalues: u0 (ref), u1 (ref), u2 (ref); types: a1: string
                if #u0 == 0 then
                    return nil
                end

                local v1 = u1
                local v2 = {chips = table.clone(u0)}
                local v3 = u2

                if not v3 then
                    v3 = true

                    if v1 ~= nil then
                        v3 = (string.match(a1, "^%s*(.-)%s*$") or "")
                            ~= (string.match(v1, "^%s*(.-)%s*$") or "")
                    end
                end

                v2.typedText = v3
                v2.resolvedPrompt = v1

                return v2
            end,
            restore = function(a1) -- Line: 62; upvalues: u0 (ref), u1 (ref), u2 (ref); types: a1: table
                u0 = table.clone(a1.chips)
                u1 = a1.resolvedPrompt
                u2 = a1.typedText
            end,
        }
    end,
}