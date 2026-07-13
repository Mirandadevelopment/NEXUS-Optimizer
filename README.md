# NEXUS OPTIMIZER v7.0 🚀

[![GitHub License](https://img.shields.io/github/license/Mirandadevelopment/NEXUS-Optimizer?style=flat-square)](LICENSE)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue?style=flat-square&logo=powershell)](https://www.microsoft.com/en-us/download/details.aspx?id=54616)
[![Windows](https://img.shields.io/badge/Windows-10%2B-blue?style=flat-square&logo=windows)](https://www.microsoft.com/windows/)

**Otimizador de PC profissional para Windows com suporte multilíngue (10+ idiomas)**

**Contato:** 💬 [Discord: mirandadeveloper](https://discord.gg/seu-servidor)

---

## 📋 Descrição

NEXUS OPTIMIZER é uma ferramenta poderosa e profissional para limpeza, otimização e debloating de computadores Windows. Com suporte automático para 10+ idiomas, ela fornece uma solução completa para melhorar o desempenho do seu PC.

## 🌍 Idiomas Suportados

- 🇧🇷 **Português (Brasil)** - pt-BR
- 🇺🇸 **English (USA)** - en-US
- 🇪🇸 **Español (España)** - es-ES
- 🇫🇷 **Français** - fr-FR
- 🇩🇪 **Deutsch** - de-DE
- 🇮🇹 **Italiano** - it-IT
- 🇷🇺 **Русский** - ru-RU
- 🇨🇳 **中文 (简体)** - zh-CN
- 🇯🇵 **日本語** - ja-JP
- 🇰🇷 **한국어** - ko-KR

*A detecção de idioma é automática baseada nas configurações do seu Windows*

## ⚡ Features

✨ **Limpeza de Arquivos**
- 🗑️ Remove arquivos temporários do Windows e aplicativos
- 💾 Limpa cache do sistema e navegadores
- 📋 Limpa logs do Event Viewer

🔧 **Otimização do Sistema**
- ⚙️ Desabilita serviços desnecessários
- 📡 Desabilita telemetria e rastreamento
- 🔔 Remove notificações intrusivas
- ⚡ Otimiza programas de inicialização

📦 **Remoção de Software**
- 📦 Remove bloatware e apps pré-instaladas
- 🔧 Limpa drivers desatualizados

🌐 **Rede**
- 🌐 Limpa cache DNS
- ⚡ Otimiza configurações de rede

## 📥 Instalação

### Requisitos
- Windows 10 ou superior
- PowerShell 5.1+
- Acesso como **Administrador**

### Passos Rápidos

**Opção 1: Executar diretamente (Recomendado)**
```powershell
# 1. Abra PowerShell como Administrador
# 2. Execute:
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force
.\NEXUS-OPTIMIZER.ps1
```

**Opção 2: Usar script de instalação**
```batch
# Execute como Administrador
INSTALL.bat
```

## 🚀 Uso

1. **Faça download** do script mais recente
2. **Clique com direito** → "Executar com PowerShell"
3. **Confirme o UAC** (privilégios de administrador)
4. **Escolha os recursos** que deseja executar
5. **Aguarde a otimização** terminar
6. **Reinicie o PC** (recomendado)

## ⚠️ Avisos Importantes

- ✅ **Sempre crie um Ponto de Restauração** antes de usar
- ✅ **Faça backup de seus arquivos importantes**
- ✅ **A ferramenta requer privilégios de administrador**
- ✅ **Alguns recursos podem precisar reinicialização**
- ⚠️ **Use com cautela** - modificações no registro do Windows

## 📊 O que é Otimizado?

| Recurso | Descrição | Risco |
|---------|-----------|-------|
| Temp Files | Remove arquivos temporários | ✅ Seguro |
| Cache | Limpa cache do sistema | ✅ Seguro |
| Serviços | Desabilita serviços não essenciais | ⚠️ Médio |
| Telemetria | Remove rastreamento da Microsoft | ✅ Seguro |
| Bloatware | Remove apps pré-instaladas | ⚠️ Médio |
| Drivers | Limpa drivers obsoletos | ⚠️ Médio |
| Notificações | Desabilita notificações | ✅ Seguro |
| Event Logs | Limpa histórico de eventos | ✅ Seguro |
| DNS | Limpa cache DNS | ✅ Seguro |

## 🛠️ Troubleshooting

### Problema: "Acesso Negado"
**Solução:** Execute como Administrador (clique direito → Executar como administrador)

### Problema: "Não é reconhecido como comando"
**Solução:** Execute no PowerShell, não em CMD

### Problema: Mudar linguagem
**Solução:** Modifique a variável `$SystemLanguage` no script

## 📝 Changelog

### v7.0 (2025)
Added
✨ Métrica v6.0 v7.0 Melhoria
✨ Features 50+ 200+ ⬆️ 4x
✨ Abas/Tabs 6 14 ⬆️ 2.3x
✨ Idiomas 10 15 ⬆️ 1.5x
✨ Presets 5 6 ⬆️ 1.2x
✨ Comparado c/ WinUtil 1.7x melhor ⬆️ 3.9x

### v3.0 (2025)
- ✅ Suporte multilíngue (10+ idiomas)
- ✅ Detecção automática de idioma
- ✅ Nova interface melhorada
- ✅ 10 módulos de otimização
- ✅ Tratamento robusto de erros

### v2.0 (2025)
- Corrigido: Admin privilege validation
- Adicionado: Error handling com try/catch
- Melhorado: Cálculo de espaço liberado

### v1.0 (2025)
- Versão inicial

## 📞 Suporte

**Discord:** mirandadeveloper  
**GitHub Issues:** [Abra uma issue](https://github.com/Mirandadevelopment/NEXUS-Optimizer/issues)

## 📄 Licença

Este projeto está licenciado sob a MIT License - veja o arquivo [LICENSE](LICENSE) para detalhes.

## 🤝 Contribuindo

Contribuições são bem-vindas! Por favor:

1. Faça um Fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## ⭐ Créditos

Desenvolvido com ❤️ por **mirandadeveloper**

Inspirado em ferramentas profissionais de otimização do Windows.

---

**⭐ Se este projeto foi útil, deixe uma star! ⭐**
