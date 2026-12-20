-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Fonts.getFontFromName
-- Decompile time: 0.97 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local validateFont = require(Parent.Validator.validateFont)
local FontLoader = require(script.Parent.FontLoader)

require(Parent.StyleTypes)

return function(a1, a2) -- Line: 9; upvalues: FontLoader (val), Constants (val), validateFont (val)
    local v1 = FontLoader.new(a2)
    local v2 = {}
    local v3 = Constants.FontName.Gotham:lower()
    v2[v3] = (v1:loadFont())
    v3 = Constants.FontName.Classic:lower()
    v2[v3] = (v1:loadFont(Enum.Font.Cartoon))
    v3 = nil

    if a1 ~= nil and #a1 > 0 then
        v3 = v2[a1:lower()]
    end

    if v3 == nil then
        v3 = v2[Constants.DefaultFontName:lower()]
    end

    assert((validateFont(v3)))

    return v3
end