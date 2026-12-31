hook.Add( "InitPostEntity", "some_unique_name", function()
	if not file.Exists("nyx-intro.txt", "DATA") then
        file.Write("nyx-intro.txt","")
        LocalPlayer().IsNew = true
    end
end )