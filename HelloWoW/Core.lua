local addonName, ns = ...

local PREFIX = "|cff00ccff[" .. addonName .. "]|r "

function ns.Print(message)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. tostring(message))
    else
        print(PREFIX .. tostring(message))
    end
end

function ns.HandleSlashCommand(msg)
    local trimmed = strtrim(msg or "")
    if trimmed == "" then
        local version, build, _, interfaceVersion = GetBuildInfo()
        ns.Print(
            format(
                "Hello from %s! Client %s (build %s, interface %s). Try '/hw ping'.",
                addonName,
                tostring(version),
                tostring(build),
                tostring(interfaceVersion)
            )
        )
        return
    end

    ns.Print("Test command received: " .. trimmed)
end

local eventFrame = CreateFrame("Frame")
ns.eventFrame = eventFrame

eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", function(self, event, loadedAddon)
    if event ~= "ADDON_LOADED" or loadedAddon ~= addonName then
        return
    end

    self:UnregisterEvent("ADDON_LOADED")
    ns.Print("Loaded. Type /hellowow or /hw to test.")
end)

SLASH_HELLOWOW1 = "/hellowow"
SLASH_HELLOWOW2 = "/hw"
SlashCmdList["HELLOWOW"] = function(msg)
    ns.HandleSlashCommand(msg)
end
