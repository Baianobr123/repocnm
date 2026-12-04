# Cine Mundo — Repositório Kodi

Repositório para instalar e **atualizar** o addon pelo próprio Kodi.

## Estrutura
```
repo/
  addons.xml
  addons.xml.md5
  plugin.video.BHSXTREAM/plugin.video.BHSXTREAM-1.2.1.zip
  repository.cinemundo/repository.cinemundo-1.0.0.zip
repository.cinemundo/   # fontes do addon do repositório
```

## 1. Subir no GitHub
1. Crie um repositório (ex: `cine-mundo-repo`)
2. Envie **todo o conteúdo desta pasta** para a branch `main`
3. Edite `repository.cinemundo/addon.xml` e troque:
   - `SEU_USUARIO` → seu usuário GitHub
   - `SEU_REPO` → nome do repositório
4. Gere de novo o zip do repositório (passo abaixo) e faça push

## 2. Depois de mudar SEU_USUARIO/SEU_REPO
```bash
# na pasta raiz deste projeto
rm repo/repository.cinemundo/repository.cinemundo-1.0.0.zip
zip -r repo/repository.cinemundo/repository.cinemundo-1.0.0.zip repository.cinemundo
# atualizar addons.xml se necessário (ou use o script)
```

## 3. Instalar no Kodi
1. Baixe: `repo/repository.cinemundo/repository.cinemundo-1.0.0.zip`
2. Kodi → Add-ons → Instalar de um arquivo zip → escolha esse zip
3. Add-ons → Baixar → Cine Mundo Repo → Cine Mundo
4. Atualizações futuras aparecem em **Meus add-ons** quando você subir versão nova no GitHub

## 4. Publicar atualização do addon
1. Aumente a versão em `plugin.video.BHSXTREAM/addon.xml`
2. Gere novo zip em `repo/plugin.video.BHSXTREAM/plugin.video.BHSXTREAM-X.Y.Z.zip`
3. Atualize `repo/addons.xml` e `repo/addons.xml.md5`
4. `git push`


## Página inicial (index)

O arquivo `index.html` na raiz serve como site de download.

### Ativar no GitHub Pages
1. Suba o repo para o GitHub
2. **Settings → Pages → Deploy from branch**
3. Branch: `main` · pasta: `/ (root)`
4. Depois de 1 minuto abra:
   `https://SEU_USUARIO.github.io/SEU_REPO/`

Nessa página tem o botão para baixar o ZIP do repositório.

### Sem index também funciona
Você pode baixar o ZIP direto pela URL raw:

`https://raw.githubusercontent.com/SEU_USUARIO/SEU_REPO/main/repo/repository.cinemundo/repository.cinemundo-1.0.0.zip`

Ou, com Pages:

`https://SEU_USUARIO.github.io/SEU_REPO/repo/repository.cinemundo/repository.cinemundo-1.0.0.zip`
