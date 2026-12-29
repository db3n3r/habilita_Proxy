dim oShell
set oShell = Wscript.CreateObject("Wscript.Shell")
'endereco sugerido quando o Windows ainda nao tem um proxy configurado
configproxy = "proxy:4731"

if msgbox("Habilitar Proxy?", vbQuestion or vbYesNo) = vbYes then
    on error resume next
    atual = oShell.RegRead("HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings\ProxyServer")
    on error goto 0
    if atual <> "" then configproxy = atual

    endereco = trim(inputbox("Endereco do proxy (servidor:porta):", "Habilitar Proxy", configproxy))
    if endereco = "" then
        msgbox "Nenhum endereco informado. Nada foi alterado.", vbExclamation, "Habilitar Proxy"
    else
        oShell.RegWrite "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings\ProxyEnable", 1, "REG_DWORD"
        oShell.RegWrite "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings\ProxyServer", endereco, "REG_SZ"
    end if
else
    oShell.RegWrite "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings\ProxyEnable", 0, "REG_DWORD"
end if

Set oShell = Nothing
