-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useComposerParentTextPadding
-- Decompile time: 4.66 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local u12 = UDim.new(0, 0)

local function ensureUIPadding(a1) -- Line: 37; types: a1: userdata
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        return UIPadding
    end

    local UIPadding_2 = Instance.new("UIPadding")
    UIPadding_2.Parent = a1

    return UIPadding_2
end

local function isZeroed(a1) -- Line: 47; upvalues: u12 (val); types: a1: userdata
    local v1 = false

    if a1.PaddingTop == u12 then
        v1 = false

        if a1.PaddingBottom == u12 then
            v1 = false

            if a1.PaddingLeft == u12 then
                v1 = a1.PaddingRight == u12
            end
        end
    end

    return v1
end

local function relocateBoxPadding(a1) -- Line: 54; upvalues: u12 (val); types: a1: userdata
    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding == nil then
        return
    end

    local v1 = false

    if UIPadding.PaddingTop == u12 then
        v1 = false

        if UIPadding.PaddingBottom == u12 then
            v1 = false

            if UIPadding.PaddingLeft == u12 then
                v1 = UIPadding.PaddingRight == u12
            end
        end
    end

    if v1 then
        return
    end

    local Parent = a1.Parent

    if Parent ~= nil and Parent:IsA("GuiObject") then
        local v2
        local UIPadding_2 = Parent:FindFirstChildOfClass("UIPadding")

        if not UIPadding_2 then
            local UIPadding_3 = Instance.new("UIPadding")
            UIPadding_3.Parent = Parent
            v2 = UIPadding_3
        else
            v2 = UIPadding_2
        end

        v2.PaddingTop = UIPadding.PaddingTop
        v2.PaddingBottom = UIPadding.PaddingBottom
        v2.PaddingLeft = UIPadding.PaddingLeft
        v2.PaddingRight = UIPadding.PaddingRight
        UIPadding.PaddingTop = u12
        UIPadding.PaddingBottom = u12
        UIPadding.PaddingLeft = u12
        UIPadding.PaddingRight = u12
    end
end

local function tryRelocate(a1) -- Line: 86; upvalues: relocateBoxPadding (val); types: a1: userdata
    local v1 = nil

    if a1:IsA("TextBox") then
        v1 = a1
    elseif a1:IsA("UIPadding") then
        local Parent = a1.Parent

        if Parent and Parent:IsA("TextBox") then
            v1 = Parent
        end
    end

    if v1 ~= nil then
        if v1.Name == "TextBox" or v1.Name == "MobileTextBox" then
            relocateBoxPadding(v1)
        end
    end
end

return function(a1) -- Line: 101; upvalues: React (val), tryRelocate (val); types: a1: boolean
    local u4 = React.useRef(nil)
    return React.useCallback(
        function(a1_2) -- Line: 104; upvalues: u4 (val), a1 (val), tryRelocate (upval); types: a1_2: userdata?
            if u4.current ~= nil then
                u4.current:Disconnect()

                u4.current = nil
            end

            if a1_2 ~= nil and a1 then
                for i, j in a1_2:GetDescendants() do
                    tryRelocate(j)
                end

                u4.current = a1_2.DescendantAdded:Connect(tryRelocate)
            end
        end,
        {a1}
    )
end