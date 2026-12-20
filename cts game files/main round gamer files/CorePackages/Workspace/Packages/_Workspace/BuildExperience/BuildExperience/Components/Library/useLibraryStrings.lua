-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useLibraryStrings
-- Decompile time: 3.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(script.Parent.LibraryTypes)

local u20 = {
    title = LocalizationStrings.LIBRARY_TITLE,
    empty = LocalizationStrings.LIBRARY_EMPTY,
    image = LocalizationStrings.LIBRARY_IMAGES_2D,
    sound = LocalizationStrings.LIBRARY_SOUNDS,
    modelUnavailable = LocalizationStrings.LIBRARY_MODEL_UNAVAILABLE,
    searchPlaceholder = LocalizationStrings.LIBRARY_SEARCH_PLACEHOLDER,
}
local u27 = {}
u27.model = {LocalizationStrings.LIBRARY_OBJECTS_3D, "3D Objects"}
u27.object = {LocalizationStrings.LIBRARY_OBJECT, "Object"}
u27.world = {LocalizationStrings.LIBRARY_WORLD, "World"}
u27.searchEmpty = {LocalizationStrings.LIBRARY_SEARCH_EMPTY, "No search results found"}
u27.selectAll = {LocalizationStrings.LIBRARY_SELECT_ALL, "Select all"}
u27.selectFirst = {LocalizationStrings.LIBRARY_SELECT_FIRST, "Select first {count}"}

return function() -- Line: 29; upvalues: Localization (val), u20 (val), React (val), u27 (val)
    local err, success, v1, v2
    local v3 = Localization.Hooks.useLocalization(u20)
    local u63 = React.useContext(Localization.LocalizationRoactContext)
    local v4 = table.clone(v3)
    local v5 = nil
    local v6 = nil

    for i, j in u27, v5, v6 do
        local u44 = j[1]
        v2 = j[2]
        success, err = pcall(function() -- Line: 35; upvalues: u63 (val), u44 (val)
            assert(u63 ~= nil, "Library localization context is unavailable")
            return u63:Format(u44)
        end)
        v1 = if not success then
            v2
        else
            if type(err) ~= "string" then
                v2
            else
                if err == "" then v2 else if err == u44 then v2 else err
        v4[i] = v1
    end

    local v7 = React.useRef(v4)

    for k, n in v4 do
        if v7.current[k] ~= n then
            v7.current = v4
            break
        end
    end

    return v7.current
end