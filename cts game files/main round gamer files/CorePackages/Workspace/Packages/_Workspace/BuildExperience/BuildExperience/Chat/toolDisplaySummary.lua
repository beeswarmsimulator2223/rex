-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.toolDisplaySummary
-- Decompile time: 3.31 ms

local u0 = {execute_luau = true, verify_luau = true}

local function cleanSummary(a1) -- Line: 7
    if typeof(a1) ~= "string" then
        return nil
    end

    local v1 = string.match(a1, "^%s*(.-)%s*$")

    if v1 == "" then
        return nil
    end

    return (string.sub(v1, 1, (utf8.offset(v1, 121) or #v1 + 1) - 1))
end

local function getLeadingComment(a1) -- Line: 20
    local v1, v2, v3

    if typeof(a1) ~= "string" then
        return nil
    end

    for i in string.gmatch(a1, "[^\r\n]+") do
        v1 = string.match(i, "^%s*(.-)%s*$")

        if v1 ~= "" and string.sub(v1, 1, 3) ~= "--!" then
            if string.sub(v1, 1, 2) == "--" and string.match(v1, "^%-%-%[=*%[") == nil then
                v2 = string.match(v1, "^%-%-+%s*(.*)$")

                if typeof(v2) ~= "string" then
                    return nil
                end

                v3 = string.match(v2, "^%s*(.-)%s*$")

                if v3 == "" then
                    return nil
                end

                return (string.sub(v3, 1, (utf8.offset(v3, 121) or #v3 + 1) - 1))
            end

            return nil
        end
    end

    return nil
end

return {
    getToolDisplaySummary = function(a1, a2) -- Line: 37; upvalues: u0 (val), getLeadingComment (val); types: a1: string?
        local v1

        if typeof(a2) ~= "table" then
            return nil
        end

        local _display_summary = a2._display_summary

        if typeof(_display_summary) == "string" then
            local v2 = string.match(_display_summary, "^%s*(.-)%s*$")
            v1 = if v2 ~= "" then
                string.sub(v2, 1, (utf8.offset(v2, 121) or #v2 + 1) - 1)
            else
                nil
        else
            v1 = nil
        end

        if v1 ~= nil then
            return v1
        end

        if a1 ~= nil and u0[a1] then
            return (getLeadingComment(a2.code))
        end

        return nil
    end,
}