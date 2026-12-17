# Conta Certa ERP V055 para Android

Projeto offline para Android 8 ou superior, com WebView atualizado. Celulares e tablets ARM de 32 ou 64 bits e emulador x86_64. Não há banco de clientes no projeto. Não envie bancos, backups, PDFs, senhas ou arquivos de chave para o repositório.

## Como usar

1. Faça o upload do próprio CONTA_CERTA_ERP_ANDROID_V055_GITHUB.zip fechado na raiz do repositório privado. Nunca envie o ZIP de dados do ERP.
2. Na aba Actions, edite o workflow antigo que parou em Conferir chave permanente. Substitua todo o conteúdo pelo YAML de .github/workflows/android.yml incluído aqui. Use apenas um workflow. Na versão nova não é preciso cadastrar segredos. Se preferir um repositório novo, envie o ZIP e crie o arquivo .github/workflows/android.yml na raiz com o mesmo conteúdo.
3. Salve em main ou master e acompanhe a nova execução Conta Certa V055 em Actions. A execução antiga continuará vermelha porque corresponde ao código anterior.
4. Na execução nova concluída baixe o artefato Conta-Certa-V055-Windows. Extraia o pacote inteiro no Windows 10 ou 11 de 64 bits em uma pasta local. Execute GERAR_APK_V055.bat. Ele usa o Java portátil e as ferramentas que acompanham o pacote. Aguarde a verificação da assinatura.
5. Copie Conta_Certa_V055.apk para o celular ou tablet. O arquivo ContaCerta.release é intermediário. Não renomeie nem instale esse arquivo. O APK final é gerado no computador.

## Chave para atualizações

Se já assinou uma versão definitiva, use o mesmo computador e usuário do Windows. Se trocou de computador, restaure o arquivo de assinatura anterior no caminho abaixo antes de executar o gerador. Um segredo cadastrado somente no GitHub não é lido pela V055.

O gerador reutiliza %LOCALAPPDATA%\ContaCertaERP_Assinatura\CHAVE_PRIVADA_NAO_PUBLICAR.txt. Se o arquivo estiver ausente, cria uma chave nova. Guarde uma cópia privada protegida do arquivo fora do computador. Ele contém a chave e a senha. Não publique nem envie a ninguém. Use a mesma chave nas próximas versões. O projeto usa br.com.contacerta.erp com código de versão 5501.

O nome é Conta Certa - V055 e o ícone é o brasão original da V052. Para fixar o atalho toque em Mais e Adicionar atalho à tela inicial. O Android pode abreviar o nome.

Antes de atualizar, exporte todas as bases do aparelho. Se já usa a V053 ou V054 definitiva, instale como atualização com a mesma chave. Se o Android indicar conflito, preserve o aplicativo instalado e confira a chave. A V053 TESTE tem identificador diferente. Exporte cada base nela e importe na V055. Confirme os dados antes de remover qualquer versão.

## Preservar os dados do computador

1. Em cada computador faça backup e feche o ERP. No Windows pressione Win + R e digite %LOCALAPPDATA%\ContaCertaV052_Atualizacao. Se ainda usar V051 entre em %LOCALAPPDATA%\ContaCertaV051_Atualizacao.
2. Execute EXPORTAR_BASE_ATUAL.bat e confirme S. O ZIP fica em %LOCALAPPDATA%\ContaCertaERP\Exportacoes. Use o ZIP de DADOS com dados/conta_certa.db. Não use o ZIP do instalador nem o do GitHub.
3. Transfira o arquivo de forma privada por cabo USB para o aparelho. No app escolha Minhas bases > Importar ZIP ou banco .db. Nomeie a cópia como Desktop ou Notebook e confira saldos, clientes, produtos e vendas. Importe somente arquivos seus. Limite de 1 GB por banco. Reserve espaço para a cópia, importação e backup.
4. Cada importação cria uma base separada. Toque no nome no topo para alternar entre elas. Não há sincronização, mesclagem ou envio automático de volta ao Windows. Eleja uma base principal para novos lançamentos. O backup Android serve para restaurar no aplicativo em outra base. Não substitua o banco do Windows pelo arquivo do Android.
5. Use Exportar backup ZIP e guarde fora do aparelho. Os arquivos exportados contêm informações privadas e não têm senha. Confira o backup importando uma cópia de teste antes de desinstalar ou limpar dados. A troca da antiga V053 TESTE para a versão definitiva exige exportar e importar se quiser transferir lançamentos.

## Funções disponíveis

Visão geral, cadastro de clientes e produtos, estoque, venda com vários itens, fiado, pagamento e saldo por cliente. Venda a prazo abre título a receber. Venda fiada movimenta o razão do fiado. Não registre a mesma venda pelas duas opções. O estoque precisa cobrir os itens. Novas vendas usam a data atual do aparelho.

Ao salvar uma venda a prazo ou fiado, confira o vencimento e os dados para gerar PDF. Pagamentos permitem recibo e, quando há saldo, promissória do restante. Evite duplicar títulos. Recolha e cancele o original anterior antes de substituir. Imprima e colha a assinatura. PDFs antigos são históricos e podem estar quitados. Consulte Mais > Promissórias e recibos para recuperar o arquivo. Arquivos PDF já guardados no banco são preservados. Arquivos avulsos e imagens externas ao banco não acompanham o ZIP.

Consultas de títulos a pagar e receber, vendas, bancos, boletos, cálculos de cheques, fornecedores, plano e centros de custo. Relatórios gerenciais de Diário, Razão, DRE, balancete e pendências. Não há todas as funções da V052 de Windows. Edição ou estorno de movimentos, conciliação OFX, manutenção de títulos e rotinas fiscais completas não foram portadas. Não lance no Android esperando que dados sejam mesclados no computador.

## Verificações

O workflow executa os testes do banco em projeto/teste.py e valida o JavaScript. Ele compila a versão release, confere o identificador da aplicação, prepara o assinador para Windows e verifica duas assinaturas em uma pasta descartável do executor. O artefato não leva chave privada. A assinatura que vale para as suas atualizações é a realizada localmente.
