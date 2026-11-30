# Publicar um PDF com GitHub Pages

O PDF está diretamente na raiz do repositório: `exemplo.pdf`.

Depois de ativares o GitHub Pages, qualquer PDF que coloques na raiz e envies com `git push` fica acessível online pelo respetivo nome de ficheiro.

## Configuração inicial (uma única vez)

1. Liga esta pasta ao repositório GitHub já criado:

   ```bash
   git remote add origin https://github.com/TEU-UTILIZADOR/TEU-REPOSITORIO.git
   git push -u origin main
   ```

2. No GitHub, abre **Settings → Pages** e escolhe:

   - **Source:** Deploy from a branch
   - **Branch:** `main`
   - **Folder:** `/(root)`

3. Guarda. O PDF de teste fica disponível em:

   ```text
   https://TEU-UTILIZADOR.github.io/TEU-REPOSITORIO/exemplo.pdf
   ```

## Atualizar no dia da apresentação

Substitui `exemplo.pdf` pelo teu PDF final (ou usa outro nome) e faz push:

```bash
git add exemplo.pdf
git commit -m "Atualiza apresentação"
git push
```

Se usares, por exemplo, `apresentacao-final.pdf`, o link passa a ser:

```text
https://TEU-UTILIZADOR.github.io/TEU-REPOSITORIO/apresentacao-final.pdf
```
