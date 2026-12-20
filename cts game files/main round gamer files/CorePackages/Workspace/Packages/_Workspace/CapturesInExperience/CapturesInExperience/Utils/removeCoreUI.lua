-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.removeCoreUI
-- Decompile time: 3.92 ms

local Parent_2 = script.Parent.Parent
local CoreGui = game:GetService("CoreGui")
local Constants = require(Parent_2.Constants)
local u16 = game:DefineFastFlag("CapturesRecursiveCoreUIRemoval", false)

return function() -- Line: 8; upvalues: Constants (val), u16 (val), CoreGui (val)
    local u92 = {}

    local function shouldRemoveUI(a1) -- Line: 11; upvalues: Constants (upval)
        if not a1:IsA("LayerCollector")
            or a1:IsA("BillboardGui")
            or not a1.Enabled
            or a1.Name == Constants.OverlayName then
            return false
        end

        return true
    end

    if not u16 then
        for i, j in CoreGui:GetChildren() do
            if j:IsA("Folder") then
                for k, n in j:GetChildren() do
                    if if n:IsA("LayerCollector") then
                        if not n:IsA("BillboardGui") then
                            if n.Enabled then n.Name ~= Constants.OverlayName else false
                        else
                            false
                    else
                        false then
                        n.Enabled = false
                        table.insert(u92, n)
                    end
                end
            end

            if if j:IsA("LayerCollector") then
                if not j:IsA("BillboardGui") then
                    if j.Enabled then j.Name ~= Constants.OverlayName else false
                else
                    false
            else
                false then
                j.Enabled = false
                table.insert(u92, j)
            end
        end
    else
        local searchInstance

        function searchInstance(a1)
            -- Line: 34
            -- upvalues: Constants (upval), u92 (val), searchInstance (val)
            -- types: a1: userdata
            if not a1:IsA("Folder") and not a1:IsA("CoreGui") then
                if if a1:IsA("LayerCollector") then
                    if not a1:IsA("BillboardGui") then
                        if a1.Enabled then a1.Name ~= Constants.OverlayName else false
                    else
                        false
                else
                    false then
                    a1.Enabled = false
                    table.insert(u92, a1)
                end

                return
            end

            for i, j in a1:GetChildren() do
                searchInstance(j)
            end
        end

        searchInstance(CoreGui)
    end

    return function() -- Line: 70; upvalues: u92 (val)
        for i, j in u92 do
            j.Enabled = true
        end
    end
end