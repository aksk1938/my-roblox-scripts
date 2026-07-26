local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Food Order Script",
    Icon = 0,
    LoadingTitle = "Loading...",
    LoadingSubtitle = "by User",
    Theme = "Default",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
        FolderName = nil,
        FileName = "FoodScript"
    },
    Discord = {
        Enabled = true,
        Invite = "wAWjWaD7pe",
        RememberJoins = true
    },
    KeySystem = true,
    KeySettings = {
        Title = "Key System",
        Subtitle = "Enter your key",
        Note = "No key? Get it from the Discord server",
        FileName = "FoodScriptKey",
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {"MukbangFreeRobuxLOL"}
    }
})

local Tab1 = Window:CreateTab("Get Robux Food", "pizza")

local Input = Tab1:CreateInput({
    Name = "Food Name",
    CurrentValue = "",
    PlaceholderText = "Enter food name (example Spicy Seafood Boil)",
    RemoveTextAfterFocusLost = false,
    Flag = "FoodNameInput",
    Callback = function(Text)
    end,
})

Tab1:CreateButton({
    Name = "Get food",
    Callback = function()
        local foodName = Input.CurrentValue
        if foodName == "" then
            Rayfield:Notify({
                Title = "Error",
                Content = "Please enter a food name first!",
                Duration = 3,
                Image = 4483362458,
            })
            return
        end
        
        local args = {
            {
                foodName
            }
        }
        game:GetService("ReplicatedStorage"):WaitForChild("PlaceFoodOrder"):FireServer(unpack(args))
        
        Rayfield:Notify({
            Title = "Success",
            Content = "Ordered: " .. foodName,
            Duration = 3,
            Image = 4483362458,
        })
    end,
})

local Tab2 = Window:CreateTab("Inf Bites", "cookie")

Tab2:CreateButton({
    Name = "Run Script",
    Callback = function()
        Rayfield:Notify({
            Title = "Execute?",
            Content = "Warning, this works only on private servers!",
            Duration = 999,
            Image = 4483362458,
            Buttons = {
                Yes = function()
                    loadstring(game:HttpGet("https://rawscripts.net/raw/Mukbang-Game-Testing-Almost-inf-eat-laggi-in-mobile-240935"))()
                    Rayfield:Notify({
                        Title = "Executed",
                        Content = "Inf Bites script executed!",
                        Duration = 3,
                        Image = 4483362458,
                    })
                end,
                No = function()
                    Rayfield:Notify({
                        Title = "Cancelled",
                        Content = "Script execution cancelled.",
                        Duration = 3,
                        Image = 4483362458,
                    })
                end
            }
        })
    end,
})

local Tab3 = Window:CreateTab("Debug", "wrench")

Tab3:CreateButton({
    Name = "Discord Server",
    Callback = function()
        setclipboard("https://discord.gg/wAWjWaD7pe")
        Rayfield:Notify({
            Title = "Discord",
            Content = "Invite link copied to clipboard!",
            Duration = 3,
            Image = 4483362458,
        })
    end,
})

Tab3:CreateButton({
    Name = "Reset Key",
    Callback = function()
        if isfile("FoodScriptKey.rfld") then
            delfile("FoodScriptKey.rfld")
            Rayfield:Notify({
                Title = "Success",
                Content = "Key has been reset! Rejoin to enter new key.",
                Duration = 3,
                Image = 4483362458,
            })
        else
            Rayfield:Notify({
                Title = "Info",
                Content = "No saved key found.",
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

Rayfield:LoadConfiguration()
