function NYX.Sounds.GetSound(ID)
    return NYX.Sounds.Config.Index[ID][math.random(1,#NYX.Sounds.Config.Index[ID])]
end