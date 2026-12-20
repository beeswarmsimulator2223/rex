-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.RobloxMarkdown.NoNestedQuote
-- Decompile time: 2.37 ms

local Parent = (script:FindFirstAncestor("Markdown")).Parent
local u13 = (require(Parent.CommonMark)).Internal.BlockQuoteParser.Factory.new()

local function isInsideBlockQuote(a1) -- Line: 23
    while a1 ~= nil do
        if a1.kind == "BlockQuote" then
            return true
        end

        a1:getParent()
    end

    return false
end

local v1 = {}
local u16 = {}
u16.__index = u16

function u16.new() -- Line: 38; upvalues: u16 (val)
    return (setmetatable(
        {},
        u16
    ))
end

function u16.tryStart(a1, a2, a3) -- Line: 42; upvalues: u13 (val)
    local v1 = u13:tryStart(a2, a3)

    if v1 ~= nil then
        local v2
        local v3 = a3:getMatchedBlockParser():getBlock()

        while v3 ~= nil do
            if v3.kind ~= "BlockQuote" then
                v3 = v3:getParent()
                continue
            else
                v2 = true
            end

            if v2 then
                return nil
            end

            return v1
        end

        if true then
            return v1
        end
    end

    return nil
end

v1.Factory = u16

function v1.extension() -- Line: 57; upvalues: u16 (val)
    return {
        extendParser = function(a1) -- Line: 59; upvalues: u16 (upval)
            a1:customBlockParserFactory((u16.new()))
        end,
    }
end

return v1