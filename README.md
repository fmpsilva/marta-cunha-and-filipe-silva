# Publicar uma apresentação em GitHub Pages

Este repositório mostra e disponibiliza o ficheiro `site/apresentacao.pdf` numa página web. Sempre que houver um push para `main`, o GitHub Actions publica a versão nova.

## Primeira publicação (uma única vez)

1. Liga esta pasta ao repositório GitHub já criado:

   ```bash
   git remote add origin https://github.com/TEU-UTILIZADOR/TEU-REPOSITORIO.git
   ```

2. Envia a configuração:

   ```bash
   git add .
   git commit -m "Configura publicação da apresentação"
   git push -u origin main
   ```

3. No GitHub, abre **Settings → Pages** e, em **Build and deployment**, seleciona **GitHub Actions** como fonte. É só preciso fazer isto uma vez.

4. Acrescenta o PDF e publica-o. Quando a ação terminar, o endereço será:

   ```text
   https://TEU-UTILIZADOR.github.io/TEU-REPOSITORIO/
   ```

## No dia da apresentação

Com o PDF final guardado no computador, a forma mais curta é:

```bash
./scripts/publicar-pdf.sh /caminho/para/apresentacao-final.pdf
```

O comando substitui o PDF, cria o commit e faz push. Espera que a ação **Publicar apresentação** fique verde no separador **Actions** do GitHub e abre o endereço da página. O visualizador permite apresentar diretamente no browser ou descarregar/abrir o PDF.

Em alternativa, substitui manualmente `site/apresentacao.pdf`, faz `git add`, `git commit` e `git push`.
