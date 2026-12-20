-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.textBoxRange
-- Decompile time: 1.67 ms

local utf8Range = require(script.Parent.utf8Range)

local function byteIndexAt(a1, a2) -- Line: 3; types: a1: string, a2: number
    if utf8.len(a1) == nil then
        return nil
    end

    return utf8.offset(a1, a2)
end

local function characterIndexAt(a1, a2) -- Line: 10; types: a1: string, a2: number
    if a2 < 1 then
        return nil
    end

    local v1 = utf8.len((string.sub(a1, 1, a2 - 1)))

    if v1 == nil then
        return nil
    end

    return v1 + 1
end

return {
    readCursor = function(a1) -- Line: 21; types: a1: userdata
        local Text = a1.Text
        local CursorPosition = a1.CursorPosition

        if CursorPosition < 1 then
            return nil
        end

        local v1 = utf8.len((string.sub(Text, 1, CursorPosition - 1)))

        if v1 == nil then
            return nil
        end

        return v1 + 1
    end,
    placeCursor = function(a1, a2) -- Line: 25; types: a1: userdata, a2: number
        local Text = a1.Text
        local v1 = if utf8.len(Text) ~= nil then utf8.offset(Text, a2) else nil

        if v1 ~= nil then
            a1.CursorPosition = v1
        end
    end,
    splice = function(a1, a2, a3, a4)
        -- Line: 32
        -- upvalues: utf8Range (val)
        -- types: a1: userdata, a2: number, a3: number, a4: string
        local v1, v2 = utf8Range.splice(a1.Text, a2, a3, a4)

        if v1 ~= nil and v2 ~= nil then
            a1.Text = v1
            local Text = a1.Text
            local v3 = if utf8.len(Text) ~= nil then utf8.offset(Text, v2) else nil

            if v3 ~= nil then
                a1.CursorPosition = v3
            end

            return true, v2
        end

        return false, nil
    end,
}