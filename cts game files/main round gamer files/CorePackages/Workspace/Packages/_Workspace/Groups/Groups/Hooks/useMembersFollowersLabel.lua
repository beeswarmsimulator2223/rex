-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useMembersFollowersLabel
-- Decompile time: 2.10 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(Groups.Common.TextKeys)

return function(a1) -- Line: 31; upvalues: React (val), TextKeys (val), useLocalization (val); types: a1: table
    local hasSocialModules = a1.hasSocialModules
    local count = a1.count
    local truncatedCount = a1.truncatedCount
    local u5 = a1.capitalize or false
    local v1 = {count, u5, hasSocialModules}
    local u16 = useLocalization({
        noun = React.useMemo(
            function() -- Line: 38; upvalues: count (val), hasSocialModules (val), u5 (val), TextKeys (upval)
                local v1 = count == 1

                if hasSocialModules then
                    if v1 then
                        if u5 then
                            return TextKeys.LabelMember
                        end

                        return TextKeys.LabelMemberLowerCase
                    end

                    if u5 then
                        return TextKeys.LabelMemberCapitalPlural
                    end

                    return TextKeys.LabelMemberLowerCasePlural
                end

                if v1 then
                    if u5 then
                        return TextKeys.LabelFollowerCapital
                    end

                    return TextKeys.LabelFollower
                end

                if u5 then
                    return TextKeys.LabelFollowerCapitalPlural
                end

                return TextKeys.LabelFollowerPlural
            end,
            v1
        ),
    })

    return (React.useMemo(
        function() -- Line: 61; upvalues: truncatedCount (val), count (val), u16 (val)
            return (("%* %*"):format(if not truncatedCount then tostring(count) else if truncatedCount == "" then tostring(count) else truncatedCount, u16.noun))
        end,
        {truncatedCount, count, u16.noun}
    ))
end