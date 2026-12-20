-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useAnyDescendantHasFocus
-- Decompile time: 2.91 ms

local GuiService = game:GetService("GuiService")
local Parent = (script:FindFirstAncestor("FocusNavigationUtils")).Parent
local React = require(Parent.React)

local function hasFocus(a1) -- Line: 6; upvalues: GuiService (val); types: a1: table?
    local SelectedCoreObject = GuiService.SelectedCoreObject

    if SelectedCoreObject ~= nil and a1 ~= nil then
        if SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
            return false
        end

        for i, j in a1 do
            if SelectedCoreObject ~= j and not SelectedCoreObject:IsDescendantOf(j) then
                continue
            end

            return true
        end

        return false
    end

    return false
end

return function(a1) -- Line: 25; upvalues: hasFocus (val), React (val), GuiService (val); types: a1: table?
    local v1, u8 = React.useState((hasFocus(a1)))
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 29; upvalues: a1 (val), u8 (val), hasFocus (upval), GuiService (upval)
            local u0 = nil
            local u1 = nil
            local v1 = false

            if a1 ~= nil then
                v1 = #a1 > 0
            end

            if not v1 then
                u8(false)
            else
                u8((hasFocus(a1)))

                u0 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                    -- Line: 36
                    -- upvalues: u1 (ref), hasFocus (upval), a1 (upval), GuiService (upval), u8 (upval)
                    if u1 then
                        u1:Disconnect()
                    end

                    local v1 = hasFocus(a1)
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if v1 and SelectedCoreObject then
                        u1 = SelectedCoreObject.AncestryChanged:Connect(function()
                            -- Line: 44
                            -- upvalues: SelectedCoreObject (val), u1 (upval), u8 (upval), hasFocus (upval), a1 (upval)
                            if SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
                                u1:Disconnect()
                                u8((hasFocus(a1)))
                            end
                        end)
                    end

                    u8(v1)
                end)
            end

            return function() -- Line: 58; upvalues: u0 (ref), u1 (ref)
                if u0 then
                    u0:Disconnect()
                end

                if u1 then
                    u1:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end