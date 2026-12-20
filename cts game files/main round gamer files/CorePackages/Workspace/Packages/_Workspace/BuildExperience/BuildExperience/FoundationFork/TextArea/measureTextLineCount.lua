-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.measureTextLineCount
-- Decompile time: 3.42 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Style = require(Parent.Style)
local getVisibleLineCount = require(script.Parent.getVisibleLineCount)
local chatTextAreaDebug = require(script.Parent.chatTextAreaDebug)

return function(a1)
    -- Line: 24
    -- upvalues: getVisibleLineCount (val), chatTextAreaDebug (val), Style (val)
    -- types: a1: table
    local v1 = getVisibleLineCount(a1.text, a1.maxLines)
    local v2 = 1

    if a1.text ~= "" then
        for i in string.gmatch(a1.text, "\n") do
            v2 = v2 + 1
        end
    end

    local v3 = a1.layoutWidth or 0
    local v4 = nil
    local v5 = nil
    local v6 = v1

    if a1.text == "" then
        chatTextAreaDebug.log("measure", (("empty -> lineCount=1 layoutWidth=%*"):format(v3)))
        return {lineCount = 1, newlineLineCount = 1, layoutWidth = v3}
    end

    if v3 > 0 then
        local Y = Style.GetTextSize(
            "M",
            a1.fontSize,
            a1.font,
            Vector2.new(v3, 100000),
            {addTemporaryPadding = false}
        ).Y
        local Y_2 = Style.GetTextSize(
            a1.text,
            a1.fontSize,
            a1.font,
            Vector2.new(v3, 100000),
            {addTemporaryPadding = false}
        ).Y
        v4 = Y_2

        if Y_2 > 0 and Y > 0 then
            local v7 = math.ceil(Y_2 / Y)
            local v8 = math.max(v2, v7)
            v5 = v7
            v6 = math.clamp(v8, 1, a1.maxLines)
            v4 = v8 * a1.singleLineHeight
        end
    end

    chatTextAreaDebug.log("measure", (("lineCount=%* newlines=%* wrapped=%* boundsY=%* layoutWidth=%* textLen=%*"):format(v6, v1, v5 or "nil", v4 or "nil", v3, utf8.len(a1.text) or #a1.text)))

    return {
        lineCount = v6,
        newlineLineCount = v1,
        wrappedLineCount = v5,
        layoutWidth = v3,
        boundsY = v4,
    }
end