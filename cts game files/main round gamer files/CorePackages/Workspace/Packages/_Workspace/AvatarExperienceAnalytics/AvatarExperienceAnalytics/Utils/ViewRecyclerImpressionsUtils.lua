-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.ViewRecyclerImpressionsUtils
-- Decompile time: 2.22 ms

local function findRowRoot(a1, a2) -- Line: 5; types: a1: userdata, a2: userdata?
    local Parent = a1

    while Parent ~= nil do
        if Parent == a2 then
            break
        end

        if Parent:GetAttribute("RecycledFeedRowKey") ~= nil then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

return {
    ROW_KEY_ATTRIBUTE = "RecycledFeedRowKey",
    isInHiddenRow = function(a1, a2) -- Line: 18; upvalues: findRowRoot (val); types: a1: userdata, a2: userdata?
        local v1 = findRowRoot(a1, a2)

        if v1 == nil then
            return false
        end

        if a2 ~= nil and not v1:IsDescendantOf(a2) then
            return false
        end

        local Parent = v1.Parent

        while Parent ~= nil do
            if Parent == a2 then
                break
            end

            if Parent:IsA("GuiObject") and not Parent.Visible then
                return true
            end

            Parent = Parent.Parent
        end

        return false
    end,
    getRowRelativeName = function(a1) -- Line: 35; types: a1: userdata
        local Attribute
        local v1 = {}
        local Parent = a1

        while Parent ~= nil do
            Attribute = Parent:GetAttribute("RecycledFeedRowKey")

            if Attribute ~= nil then
                return "row|" .. (tostring(Attribute)) .. "|" .. table.concat(v1, ".")
            end

            table.insert(v1, 1, Parent.Name)

            Parent = Parent.Parent
        end

        return nil
    end,
}