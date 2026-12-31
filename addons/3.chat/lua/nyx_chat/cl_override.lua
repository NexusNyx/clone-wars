hook.Add( "PlayerBindPress", "NYX.SupressChatBind", function( ply, bind, pressed )
    if bind == "messagemode" then --global Chat bind
        NYX.Chat.Open()
    else
        return
    end

    return true --Supress other actions resulting from this bind.
end )

hook.Add( "OnPlayerChat", "NYX.HideDefaultChat", function( ply, strText, bTeam, bDead ) 
    return true --Supressing any text from appearing should still let commands pass through
end )