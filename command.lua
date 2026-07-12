local success, code = pcall(function()
    return game:HttpGet("https://omnichat.losvegas.cloud/api/v1/download")
end)

if not success or not code or code == "" or string.match(code, "<!DOCTYPE") or string.match(code, "<html") or string.match(code, "error%-code") then
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "OmniChat 🔌",
            Text = "The server is currently undergoing maintenance. Please try again in a few moments!",
            Duration = 8,
            Button1 = "OK"
        })
    end)
    warn("[OmniChat] Could not load script. Server is offline or undergoing maintenance.")
else
    local func, err = loadstring(code)
    if not func then
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "OmniChat ❌",
                Text = "Error compiling loader script. Please contact the developer.",
                Duration = 8,
                Button1 = "OK"
            })
        end)
        warn("[OmniChat] Compilation error: " .. tostring(err))
    else
        func()
    end
end
