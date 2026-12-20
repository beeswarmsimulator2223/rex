-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.measureTextLineCount
-- Decompile time: 3.99 ms

local AppBlox = script:FindFirstAncestor("AppBlox")
local Style = require(AppBlox.Parent.Style)
local getVisibleLineCount = require(script.Parent.getVisibleLineCount)
local composerDebug = require(script.Parent.composerDebug)

return function(a1)
    -- Line: 24
    -- upvalues: getVisibleLineCount (val), composerDebug (val), Style (val)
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
    local v7 = v2

    if a1.text == "" then
        composerDebug.log("measure", (("empty -> lineCount=1 layoutWidth=%*"):format(v3)))
        return {lineCount = 1, unclampedLineCount = 1, newlineLineCount = 1, layoutWidth = v3}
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
            local v8 = math.ceil(Y_2 / Y)
            local v9 = math.max(v2, v8)
            v5 = v8
            v6 = math.clamp(v9, 1, a1.maxLines)
            v7 = v9
            v4 = v9 * a1.singleLineHeight
        end
    end

    composerDebug.log("measure", (("lineCount=%* newlines=%* wrapped=%* boundsY=%* layoutWidth=%* textLen=%*"):format(v6, v1, v5 or "nil", v4 or "nil", v3, utf8.len(a1.text) or #a1.text)))

    return {
        lineCount = v6,
        unclampedLineCount = v7,
        newlineLineCount = v1,
        wrappedLineCount = v5,
        layoutWidth = v3,
        boundsY = v4,
    }
end