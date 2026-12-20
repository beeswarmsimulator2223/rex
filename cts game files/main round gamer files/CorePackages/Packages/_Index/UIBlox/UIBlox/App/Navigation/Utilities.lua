-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.Utilities
-- Decompile time: 2.12 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local InputType = require(Parent.Enums.InputType)
local Parent_3 = Parent.Parent
local Cryo = require(Parent_3.Cryo)

require(Parent_2.ShortcutBar.Types)

local v1 = {}

local function v2(a1) -- Line: 10; upvalues: InputType (val), Cryo (val)
    return function(a1_2, a2) -- Line: 11; upvalues: a1 (val), InputType (upval), Cryo (upval)
        local icon = a1_2.icon

        if typeof(icon) == "string" then
            return
        end

        if typeof(icon) == "table" and icon.Image then
            return
        end

        if typeof(icon) == "EnumItem" then
            return a1_2
        end

        if #icon > 0 and typeof(icon[1]) == "EnumItem" and a1 == InputType.MouseAndKeyboard then
            return a1_2
        end

        if icon[a1] then
            return Cryo.Dictionary.join(
                a1_2,
                {icon = icon[a1]}
            )
        end
    end
end

function v1.filterItems(a1, a2) -- Line: 35; upvalues: Cryo (val), InputType (val)
    local v1 = Cryo.List.filter(
        a1,
        function(a1, a2) -- Line: 37
            local icon = a1.icon
            local Image = true

            if typeof(icon) ~= "string" then
                Image = false

                if typeof(icon) == "table" then
                    Image = icon.Image
                end
            end

            return Image
        end
    )

    if not a2 then
        return v1
    end

    assert(a2, "Assert inputType not nil at this point to silence type checker")

    return (Cryo.List.join(
        v1,
        Cryo.List.filterMap(
            a1,
            function(a1, a2_2) -- Line: 11; upvalues: a2 (val), InputType (upval), Cryo (upval)
                local icon = a1.icon

                if typeof(icon) == "string" then
                    return
                end

                if typeof(icon) == "table" and icon.Image then
                    return
                end

                if typeof(icon) == "EnumItem" then
                    return a1
                end

                if #icon > 0
                    and typeof(icon[1]) == "EnumItem"
                    and a2 == InputType.MouseAndKeyboard then
                    return a1
                end

                if icon[a2] then
                    return Cryo.Dictionary.join(
                        a1,
                        {icon = icon[a2]}
                    )
                end
            end
        )
    ))
end

return v1