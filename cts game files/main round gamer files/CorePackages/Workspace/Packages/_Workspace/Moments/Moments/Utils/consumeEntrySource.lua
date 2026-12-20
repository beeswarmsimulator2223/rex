-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.consumeEntrySource
-- Decompile time: 2.06 ms

return function(a1, a2) -- Line: 5; types: a2: table
    if a1 and a1.getParam then
        local extraProps = a1.getParam("extraProps")

        if type(extraProps) == "table" and type(extraProps.source) == "string" then
            local v1 = ("extraProps:%*:%*"):format(tostring(extraProps), extraProps.source)

            if not a2[v1] then
                a2[v1] = true
                return extraProps.source
            end
        end

        local source_3 = a1.getParam("source")

        if type(source_3) == "string" then
            local state = a1.state
            local v2 = ("params:%*:%*"):format(tostring(if type(state) ~= "table" then state else if state.params == nil then state else state.params), source_3)

            if not a2[v2] then
                a2[v2] = true
                return source_3
            end
        end

        return "watch_tab"
    end

    return "watch_tab"
end