# habilita_Proxy

Script VBS que liga ou desliga o proxy do Windows para o usuário atual.

## Como usar

1. Dê dois cliques em `habilita_proxy.vbs`. Não precisa de permissão de administrador.
2. Responda à pergunta **Habilitar Proxy?**:
   - **Sim:** abre uma caixa para informar o endereço, no formato `servidor:porta`. Confirme com **OK** para ligar o proxy.
   - **Não:** desliga o proxy. O endereço continua salvo para a próxima vez.

Se você cancelar a caixa ou deixar o endereço vazio, nada é alterado.

Alguns programas que já estão abertos só usam a nova configuração depois de reiniciados.

## Onde trocar o endereço

A caixa já vem preenchida com o proxy configurado no Windows. Se ainda não houver nenhum, ela mostra o endereço padrão do script. Para trocar esse padrão, edite esta linha de `habilita_proxy.vbs`:

```vbs
configproxy = "proxy:4731"
```
