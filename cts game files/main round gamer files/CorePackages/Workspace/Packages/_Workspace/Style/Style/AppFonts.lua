-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Style.Style.AppFonts
-- Decompile time: 2.99 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val); types: a1: boolean
    local v1 = {_enableNewFont = a1}
    setmetatable(v1, u0)

    return v1
end

function u0.getDefault(a1) -- Line: 12
    if a1._enableNewFont then
        return Enum.Font.BuilderSans
    end

    return Enum.Font.Gotham
end

function u0.getMedium(a1) -- Line: 21
    if a1._enableNewFont then
        return Enum.Font.BuilderSansMedium
    end

    return Enum.Font.GothamMedium
end

function u0.getBlack(a1) -- Line: 30
    if a1._enableNewFont then
        return Enum.Font.BuilderSansExtraBold
    end

    return Enum.Font.GothamBlack
end

function u0.getBold(a1) -- Line: 39
    if a1._enableNewFont then
        return Enum.Font.BuilderSansBold
    end

    return Enum.Font.GothamBold
end

function u0.getSemibold(a1) -- Line: 48
    if a1._enableNewFont then
        return Enum.Font.BuilderSansMedium
    end

    return Enum.Font.GothamMedium
end

u0.default = u0.new(true)

return u0